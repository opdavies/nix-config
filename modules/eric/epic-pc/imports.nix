{ inputs, ... }:

{
  flake.modules.nixos."nixosConfigurations/epic-pc".imports = with inputs.self.modules.nixos; [
    cinnamon-desktop
    eric
  ];
}
