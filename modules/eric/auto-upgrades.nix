{
  flake.modules.nixos.eric = {
    system.autoUpgrade = {
      enable = true;

      flake = "git+https://git.oliverdavies.uk/opdavies/nix-config";
      operation = "boot";
      upgrade = false;
    };

    programs.nh = {
      enable = true;

      clean = {
        enable = true;

        dates = "daily";
        extraArgs = "--keep 5";
      };
    };
  };
}
