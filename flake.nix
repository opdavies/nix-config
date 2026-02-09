{
  nixConfig.extra-experimental-features = [ "pipe-operators" ];

  inputs = {
    agenix = {
      inputs.home-manager.follows = "home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:ryantm/agenix";
    };

    betterfox = {
      flake = false;
      url = "github:yokoffing/Betterfox";
    };

    disko = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/disko";
    };

    flake-parts.url = "github:hercules-ci/flake-parts";

    git-repo-updater = {
      inputs.flake-parts.follows = "flake-parts";
      inputs.import-tree.follows = "import-tree";
      inputs.nixpkgs.follows = "nixpkgs";
      url = "git+https://git.oliverdavies.uk/opdavies/git-repo-updater";
    };

    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager/master";
    };

    import-tree.url = "github:vic/import-tree";

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    nixos-wsl.inputs.nixpkgs.follows = "nixpkgs";
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";

    nixpkgs-2411.url = "github:nixos/nixpkgs/nixos-24.11";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-25.11";

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nur = {
      inputs.flake-parts.follows = "flake-parts";
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/NUR";
    };

    opd-cli = {
      inputs.flake-parts.follows = "flake-parts";
      inputs.nixpkgs.follows = "nixpkgs";
      url = "git+https://git.oliverdavies.uk/opdavies/opd";
    };

    rwxrob-dot = {
      flake = false;
      url = "github:rwxrob/dot";
    };

    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";
    treefmt-nix.url = "github:numtide/treefmt-nix";

    vim-textobj-xmlattr = {
      flake = false;
      url = "github:whatyouhide/vim-textobj-xmlattr";
    };

    voidrice = {
      flake = false;
      url = "github:lukesmithxyz/voidrice";
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      flake = {
        overlays = import ./overlays { inherit inputs; };
      };

      imports = [ (inputs.import-tree ./modules) ];

      perSystem =
        { lib, pkgs, ... }:
        {
          devShells.deploy = pkgs.mkShellNoCC {
            packages = [
              (pkgs.writeScriptBin "apply" ''
                #!${lib.getExe pkgs.bash}

                set -euo pipefail

                readonly command="$2"
                readonly hostname="$1"
                shift 2

                args=""

                case "$hostname" in
                  home01|home02|home03) args="--target-host \"$hostname\"";;
                esac

                sudo nixos-rebuild "$command" --flake ".#$hostname" $args
              '')

              (pkgs.writeScriptBin "apply-local" ''
                #!${lib.getExe pkgs.bash}

                set -euo pipefail

                sudo nixos-rebuild "$1" --flake ".#$(hostname)"
              '')
            ];
          };
        };
    };
}
