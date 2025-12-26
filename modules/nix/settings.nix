{
  flake.modules.nixos.base = {
    nix.settings = {
      auto-optimise-store = true;

      experimental-features = [
        "flakes"
        "nix-command"
      ];

      warn-dirty = false;
    };
  };
}
