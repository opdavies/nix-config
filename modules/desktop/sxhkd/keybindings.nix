{ lib, ... }:

{
  flake.modules.homeManager.gui =
    { pkgs, ... }:
    {
      # Re-add this temporarily for the below keybindings to work, unless all
      # scripts are migrated to rofi.
      home.packages = [ pkgs.dmenu ];

      services.sxhkd.keybindings = {
        "@F10" = "/home/opdavies/.local/bin/unmounter";
        "@F3" = "displayselect";
        "@F9" = "/home/opdavies/.local/bin/mounter";
        "super + BackSpace" = "dmenu_sys";
        "super + shift + b" = "/etc/profiles/per-user/opdavies/bin/bookmarkthis";
        "super + shift + i" = "rofi-snippets";
        "super + shift + p" = "${lib.getExe pkgs.passmenu-otp} -i";
        "super + shift + t" = "dmenu_tmux";
        "super + shift + v" = "dmenu_mpv";
        "super + x; {1, 2, 3, 4}" = "st {notes, newsboat, nmtui, bluetuith}";
        "{_, shift +, super +}XF86MonBrightness{Down,Up}" =
          "${lib.getExe pkgs.brightnessctl} set {5%-,10%-,10%,+5%,+10%,100%} --quiet";
      };
    };
}
