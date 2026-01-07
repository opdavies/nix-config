{ inputs, ... }:

{
  flake.modules.nixos."nixosConfigurations/PW05CH3L" = {
    imports = [
      inputs.nixos-wsl.nixosModules.default
    ];

    nixpkgs.hostPlatform = "x86_64-linux";

    wsl = {
      enable = true;
      defaultUser = "opdavies";
    };
  };
}
