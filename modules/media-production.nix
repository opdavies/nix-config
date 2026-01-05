{
  flake.modules.nixos.media-production =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        gimp3
        kdePackages.kdenlive
        obs-studio
      ];
    };
}
