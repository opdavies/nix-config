{
  inputs = {
    agenix = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:ryantm/agenix";
    };

    betterfox = {
      flake = false;
      url = "github:yokoffing/Betterfox";
    };

    bop-scripts = {
      flake = false;
      url = "github:breadonpenguins/scripts";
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

    nix-index-database = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/nix-index-database";
    };

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    nixvim = {
      inputs.flake-parts.follows = "flake-parts";
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/nixvim";
    };

    nixpkgs-2411.url = "github:nixos/nixpkgs/nixos-24.11";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-25.11";

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nur = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/NUR";
    };

    rwxrob-dot = {
      flake = false;
      url = "github:rwxrob/dot";
    };

    suckless = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "git+https://git.oliverdavies.uk/opdavies/suckless";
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

    z = {
      inputs.flake-parts.follows = "flake-parts";
      inputs.nixpkgs.follows = "nixpkgs";
      url = "git+https://git.oliverdavies.uk/opdavies/z";
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      flake = {
        overlays = import ./overlays { inherit inputs; };
      };

      imports = [ (inputs.import-tree ./modules) ];
    };
}
