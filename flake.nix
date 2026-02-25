{
  nixConfig.extra-experimental-features = [ "pipe-operators" ];

  inputs = {
    agenix.inputs.home-manager.follows = "home-manager";
    agenix.inputs.nixpkgs.follows = "nixpkgs";
    agenix.url = "github:ryantm/agenix";

    betterfox.flake = false;
    betterfox.url = "github:yokoffing/Betterfox";

    flake-parts.url = "github:hercules-ci/flake-parts";

    git-repo-updater.inputs.flake-parts.follows = "flake-parts";
    git-repo-updater.inputs.import-tree.follows = "import-tree";
    git-repo-updater.inputs.nixpkgs.follows = "nixpkgs";
    git-repo-updater.url = "git+https://git.oliverdavies.uk/opdavies/git-repo-updater";

    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager/master";

    import-tree.url = "github:vic/import-tree";

    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";
    nix-index-database.url = "github:nix-community/nix-index-database";

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    nixos-wsl.inputs.nixpkgs.follows = "nixpkgs";
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";

    nixpkgs-2411.url = "github:nixos/nixpkgs/nixos-24.11";

    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-25.11";

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nur.inputs.flake-parts.follows = "flake-parts";
    nur.inputs.nixpkgs.follows = "nixpkgs";
    nur.url = "github:nix-community/NUR";

    opd-cli.inputs.flake-parts.follows = "flake-parts";
    opd-cli.inputs.nixpkgs.follows = "nixpkgs";
    opd-cli.url = "git+https://git.oliverdavies.uk/opdavies/opd";

    thoughtbot-dotfiles.flake = false;
    thoughtbot-dotfiles.url = "github:thoughtbot/dotfiles";

    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";
    treefmt-nix.url = "github:numtide/treefmt-nix";
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      flake = {
        overlays = import ./overlays { inherit inputs; };
      };

      imports = [ (inputs.import-tree ./modules) ];
    };
}
