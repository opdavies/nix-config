{ withSystem, ... }:

{
  perSystem =
    { pkgs, system, ... }:
    {
      packages = {
        build = pkgs.writeShellApplication {
          name = "opd-build";

          runtimeInputs = [
            pkgs.jq
          ];

          text = ''
            # TODO: check for ./build
            # TODO: check for ./bin/build
            # TODO: check for go.mod files, run `go build`

            if [[ -f "flake.nix" ]]; then
              package_name="$(nix flake show path://"$PWD" --json | jq -r '.packages."${system}".default.name // empty')"

              if [[ -n $package_name ]]; then
                nix build --json --no-link --print-build-logs path://"$PWD" "$@"

                exit 0
              fi
            fi

            if [[ -f "package-lock.json" ]]; then
              npm run build "$@"

              exit 0
            fi

            exit 1
          '';
        };

        dev = pkgs.writeShellApplication {
          name = "opd-dev";

          runtimeInputs = [ pkgs.jq ];

          text = ''
            # TODO: check for go.mod files, run `go run`

            is_sculpin() {
              [[ -f app/config/sculpin_kernel.yml ]] && [[ -d source ]]
            }

            if [[ -x bin/dev ]]; then
              echo "bin/dev $*"
              bin/dev "$@"

              exit 0
            fi

            if [[ -f "flake.nix" ]]; then
              app_name="$(nix flake show path://"$PWD" --json | jq -r '.apps."${system}".default.name // empty')"

              if [[ -n $app_name ]]; then
                nix run path://"$PWD" "$@"

                exit 0
              fi
            fi

            if [[ -f "package-lock.json" ]]; then
              echo "npm run start $*"
              npm run start "$@"

              exit 0
            fi

            if is_sculpin; then
              echo "sculpin generate --server --watch $*"
              sculpin generate --server --watch "$@"

              exit 0
            fi

            exit 1
          '';
        };

        install = pkgs.writeShellApplication {
          name = "opd-install";

          runtimeInputs = [
            pkgs.jq
          ];

          text = ''
            # TODO: check for go.mod files, run `go get`

            if [[ -f "package-lock.json" ]]; then
              echo "npm install $*"
              npm install "$@"

              exit 0
            fi

            if [[ -f "composer.json" ]]; then
              echo "composer install $*"
              composer install "$@"

              exit 0
            fi

            exit 1
          '';
        };

        run-tests = pkgs.writeShellApplication {
          name = "opd-run-tests";

          text = ''
            # TODO: check for go.mod files, run `go test`

            if [[ -f vendor/bin/phpunit ]]; then
              echo "vendor/bin/phpunit $*"
              vendor/bin/phpunit "$@"

              exit 0
            fi

            exit 1
          '';
        };
      };
    };

  flake.homeModules.dev =
    { pkgs, ... }:
    {
      home.packages =
        let
          inherit (pkgs.stdenv.hostPlatform) system;
        in
        [
          (withSystem system (psArgs: psArgs.config.packages.build))
          (withSystem system (psArgs: psArgs.config.packages.dev))
          (withSystem system (psArgs: psArgs.config.packages.install))
          (withSystem system (psArgs: psArgs.config.packages.run-tests))

          pkgs.create-script
        ];
    };
}
