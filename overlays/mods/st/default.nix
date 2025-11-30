{ inputs, prev, ... }:

prev.st.overrideAttrs (_: {
  src = "${inputs.suckless}/st";
})
