{ inputs, lib, ... }:

let
  service = "tubearchivist";
in
{
  flake.modules.nixos."server-${service}" =
    { config, pkgs, ... }:

    let
      inherit (lib)
        mkEnableOption
        mkIf
        mkOption
        mkOverride
        types
        ;

      cfg = homelab.services.${service};
      homelab = config.homelab;
      port = 8050;
    in
    {
      options.homelab.services.${service} = {
        enable = mkEnableOption "Enable ${service}";

        homepage.category = mkOption {
          default = "Media";
          type = lib.types.str;
        };

        homepage.description = mkOption {
          default = "Your self hosted YouTube media server.";
          type = lib.types.str;
        };

        homepage.icon = mkOption {
          default = "tube-archivist.png";
          type = lib.types.str;
        };

        homepage.name = mkOption {
          default = "Tube Archivist";
          type = lib.types.str;
        };

        url = mkOption {
          type = types.str;
        };

        useACMEHost = mkOption {
          type = types.str;
        };
      };

      config = mkIf cfg.enable {
        virtualisation = {
          oci-containers.backend = "podman";
          podman.enable = true;
        };

        virtualisation.oci-containers.containers."archivist-es" = {
          image = "bbilly1/tubearchivist-es";
          pull = "newer";

          environment = {
            "ES_JAVA_OPTS" = "-Xms1g -Xmx1g";
            "discovery.type" = "single-node";
            "path.repo" = "/usr/share/elasticsearch/data/snapshot";
            "xpack.security.enabled" = "true";
            "cluster.routing.allocation.disk.watermark.flood_stage" = "98%";
            "cluster.routing.allocation.disk.watermark.high" = "97%";
            "cluster.routing.allocation.disk.watermark.low" = "95%";
          };

          environmentFiles = [
            config.age.secrets.tubearchivist-env.path
          ];

          volumes = [
            "tubearchivist_es:/usr/share/elasticsearch/data:rw"
          ];

          log-driver = "journald";

          extraOptions = [
            "--network-alias=archivist-es"
            "--network=tubearchivist_default"
          ];
        };

        systemd.services."podman-archivist-es" = {
          serviceConfig = {
            Restart = mkOverride 90 "always";
            RestartMaxDelaySec = mkOverride 90 "1m";
            RestartSec = mkOverride 90 "100ms";
            RestartSteps = mkOverride 90 9;
          };

          after = [
            "podman-network-tubearchivist_default.service"
            "podman-volume-tubearchivist_es.service"
          ];

          requires = [
            "podman-network-tubearchivist_default.service"
            "podman-volume-tubearchivist_es.service"
          ];

          partOf = [
            "podman-compose-tubearchivist-root.target"
          ];

          wantedBy = [
            "podman-compose-tubearchivist-root.target"
          ];
        };

        virtualisation.oci-containers.containers."archivist-redis" = {
          image = "redis";

          volumes = [
            "tubearchivist_redis:/data:rw"
          ];

          dependsOn = [
            "archivist-es"
          ];

          log-driver = "journald";

          extraOptions = [
            "--network-alias=archivist-redis"
            "--network=tubearchivist_default"
          ];
        };

        systemd.services."podman-archivist-redis" = {
          serviceConfig = {
            Restart = mkOverride 90 "always";
            RestartMaxDelaySec = mkOverride 90 "1m";
            RestartSec = mkOverride 90 "100ms";
            RestartSteps = mkOverride 90 9;
          };

          after = [
            "podman-network-tubearchivist_default.service"
            "podman-volume-tubearchivist_redis.service"
          ];

          requires = [
            "podman-network-tubearchivist_default.service"
            "podman-volume-tubearchivist_redis.service"
          ];

          partOf = [
            "podman-compose-tubearchivist-root.target"
          ];

          wantedBy = [
            "podman-compose-tubearchivist-root.target"
          ];
        };

        virtualisation.oci-containers.containers."tubearchivist" = {
          image = "bbilly1/tubearchivist";
          pull = "newer";

          environment = {
            "ES_URL" = "http://archivist-es:9200";
            "HOST_GID" = "1000";
            "HOST_UID" = "1000";
            "REDIS_CON" = "redis://archivist-redis:6379";
            "TA_HOST" = "https://${cfg.url}";
            "TZ" = "Europe/London";
          };

          environmentFiles = [
            config.age.secrets.tubearchivist-env.path
          ];

          volumes = [
            "/mnt/media/${service}/cache:/cache:rw"
            "/mnt/media/${service}/media:/youtube:rw"
          ];

          ports = [
            "${toString port}:8000/tcp"
          ];

          dependsOn = [
            "archivist-es"
            "archivist-redis"
          ];

          log-driver = "journald";

          extraOptions = [
            "--health-cmd=[\"curl\", \"-f\", \"http://localhost:8000/health\"]"
            "--health-interval=2m0s"
            "--health-retries=3"
            "--health-start-period=30s"
            "--health-timeout=10s"
            "--network-alias=tubearchivist"
            "--network=tubearchivist_default"
          ];
        };

        systemd.services."podman-tubearchivist" = {
          serviceConfig = {
            Restart = mkOverride 90 "always";
            RestartMaxDelaySec = mkOverride 90 "1m";
            RestartSec = mkOverride 90 "100ms";
            RestartSteps = mkOverride 90 9;
          };

          after = [
            "podman-network-tubearchivist_default.service"
            "podman-volume-tubearchivist_cache.service"
            "podman-volume-tubearchivist_media.service"
          ];

          requires = [
            "podman-network-tubearchivist_default.service"
            "podman-volume-tubearchivist_cache.service"
            "podman-volume-tubearchivist_media.service"
          ];

          partOf = [
            "podman-compose-tubearchivist-root.target"
          ];

          wantedBy = [
            "podman-compose-tubearchivist-root.target"
          ];
        };

        systemd.services."podman-network-tubearchivist_default" = {
          path = [ pkgs.podman ];

          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
            ExecStop = "podman network rm -f tubearchivist_default";
          };

          script = ''
            podman network inspect tubearchivist_default || podman network create tubearchivist_default
          '';

          partOf = [ "podman-compose-tubearchivist-root.target" ];
          wantedBy = [ "podman-compose-tubearchivist-root.target" ];
        };

        systemd.services."podman-volume-tubearchivist_cache" = {
          path = [ pkgs.podman ];

          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
          };

          script = ''
            podman volume inspect tubearchivist_cache || podman volume create tubearchivist_cache
          '';

          partOf = [ "podman-compose-tubearchivist-root.target" ];
          wantedBy = [ "podman-compose-tubearchivist-root.target" ];
        };

        systemd.services."podman-volume-tubearchivist_es" = {
          path = [ pkgs.podman ];

          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
          };

          script = ''
            podman volume inspect tubearchivist_es || podman volume create tubearchivist_es
          '';

          partOf = [ "podman-compose-tubearchivist-root.target" ];
          wantedBy = [ "podman-compose-tubearchivist-root.target" ];
        };

        systemd.services."podman-volume-tubearchivist_media" = {
          path = [ pkgs.podman ];

          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
          };

          script = ''
            podman volume inspect tubearchivist_media || podman volume create tubearchivist_media
          '';

          partOf = [ "podman-compose-tubearchivist-root.target" ];
          wantedBy = [ "podman-compose-tubearchivist-root.target" ];
        };

        systemd.services."podman-volume-tubearchivist_redis" = {
          path = [ pkgs.podman ];

          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
          };

          script = ''
            podman volume inspect tubearchivist_redis || podman volume create tubearchivist_redis
          '';

          partOf = [ "podman-compose-tubearchivist-root.target" ];
          wantedBy = [ "podman-compose-tubearchivist-root.target" ];
        };

        systemd.targets."podman-compose-tubearchivist-root" = {
          unitConfig = {
            Description = "Root target generated by compose2nix.";
          };

          wantedBy = [ "multi-user.target" ];
        };

        services.nginx.virtualHosts."${cfg.url}" = {
          forceSSL = true;
          useACMEHost = cfg.useACMEHost;

          locations."/" = {
            proxyPass = "http://localhost:${toString port}";
            recommendedProxySettings = true;
            proxyWebsockets = true;

            extraConfig = ''
              proxy_buffering off;
            '';
          };
        };

        age.secrets.tubearchivist-env.file = "${inputs.self}/secrets/tubearchivist-env.age";

        security.acme.certs.${cfg.useACMEHost}.extraDomainNames = [ cfg.url ];
      };
    };
}
