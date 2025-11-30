{ inputs, prev, ... }:

prev.dwm.overrideAttrs {
  src = "${inputs.suckless}/dwm";
}
