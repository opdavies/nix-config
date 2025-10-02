{ inputs, ... }:

{
  flake.modules.nixos.base =
    { system, ... }:
    {
      environment.systemPackages = [
        inputs.git-repo-updater.packages.${system}.default
      ];
    };
}
