{
  flake.modules.nixos."nixosConfigurations/PW05CH3L" =
    { outputs, ... }:
    {
      nixpkgs.overlays = with outputs.overlays; [
        additions
        stable-packages
      ];
    };
}
