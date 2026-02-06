{
  flake.homeModules.dev =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [ create-script ];
    };
}
