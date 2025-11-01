{ inputs, ... }:

{
  flake.modules.nixos.base =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        inputs.git-repo-updater.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
}
