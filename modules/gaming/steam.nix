{
  nixpkgs.allowedUnfreePackages = [
    "steam"
    "steam-unwrapped"
  ];

  flake.nixosModules.desktop.programs.steam.enable = true;
}
