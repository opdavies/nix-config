{ config, ... }:

{
  flake.nixosModules.desktop.imports = with config.flake.nixosModules; [
    pc
  ];
}
