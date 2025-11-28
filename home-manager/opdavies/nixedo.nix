{ pkgs, ... }:

{
  imports = [
    ./nixedo/email-filters.nix
  ];

  home.packages = with pkgs; [
    vic
    yt-dlp
  ];
}
