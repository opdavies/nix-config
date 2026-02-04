{ inputs, ... }:

{
  flake.nixosModules."nixosConfigurations/epic-pc".imports = with inputs.self.nixosModules; [
    cinnamon-desktop
    eric
  ];
}
