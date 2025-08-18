{ config, ... }:

{
  flake.modules.nixos."nixosConfigurations/nixedo".imports = with config.flake.modules.nixos; [
    pc
  ];
}
