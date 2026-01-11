{
  flake.modules.nixos."nixosConfigurations/home01" =
    { outputs, ... }:
    {
      # TODO: remove once git-exclude and git-instafix are no longer added on every host.
      nixpkgs.overlays = with outputs.overlays; [
        additions
        stable-packages
      ];
    };
}
