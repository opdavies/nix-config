{ config, lib, ... }:

{
  flake = {
    meta.owner = {
      email = "oliver@oliverdavies.uk";
      name = "Oliver Davies";
      username = "opdavies";
    };

    modules = {
      nixos.base =
        { pkgs, ... }:
        {
          users.users.${config.flake.meta.owner.username} = {
            isNormalUser = true;
            initialPassword = lib.mkForce "";
            extraGroups = [ "input" ];

            openssh.authorizedKeys.keys = [
              "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHcR57U61CmPbV/QlaqeBZh3SNmWPGC7rhJpt1Ds3d3N"
              "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDkkbYaCD9NUIQT0NnsmlyfepwjxBYeiJSBCotOpdPTyc5inFAd29DiVw98j4skfaHdzjcqWmMFmDQWM6tGkK7eg8n0WuaABmsjdEbzTtfjHwM0tRDCIh5AtoT4IvoLhwLjEI2jKM05BGCQ2m5lS//AYJK1DjiV4UH+IjXHz6oy/3eFzQwANjxWS+mbR565p21yuAu1DKEyaGeVzT1xDhgzlnZG7Cys/rFgUYpIvYDHMOFxG6hsDB8vqyHiTXniniti5tdvGGYHgRGQcynRTU12aerrqHTIOefrElXJdf3/PA8FIY/Pd3MmZocY/vvQe0EVHXWrNtnHOF3MFQ1tFyfubKO51Dcp9KmzHnyBvO4CtvGVr/upSVWfo0I/EqkIqvCvBbdSIPeH9V5hAcyWENGF4Wf0/Yqtc0dBhfXJmPVBsC2ghZp9oERK+h5Xs7DpzkT0vtkN+wjgA5weIuG8e2UVNO29LWASzlychVqb7BVa6kNn5CyGwauyIGsYvAFnUjkyJpK8qleNM3VO5x9aw26IhSKlnSE9PAdX8p7PpdoWfxWRekKTc4h6iAe7pFOENvuokAvCNsE5LolR4VrYKXjA0m3nupDNWYexAWfR3lSeSlKd9nD3OENS0biJKayZHs11iDUTxm5u5gm/U60b4z0zDXjh1H/DI/pSCG6jjaXDpw=="
            ];

            packages = with pkgs; [
              magic-wormhole
              tree
            ];
          };

          nix.settings.trusted-users = [ config.flake.meta.owner.username ];

          age.identityPaths = [
            "/home/${config.flake.meta.owner.username}/.ssh/id_rsa"
          ];

          home-manager.users.${config.flake.meta.owner.username} = {
            xdg.configFile."pam-gnupg".text = ''
              098EE055DAD2B9CB68154C6759DD38292D2273B6
              1E21B58D69FFEFAD077F152A50FEA938A3413F50
            '';
          };
        };
    };
  };
}
