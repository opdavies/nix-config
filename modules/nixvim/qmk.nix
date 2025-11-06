{
  flake.modules.nixvim.custom.plugins.qmk = {
    enable = true;

    settings = {
      layout = [
        "x x x x x _ _ _ _ _ _ _ _ _ x x x x x"
        "x x x x x x _ _ _ _ _ _ _ x x x x x x"
        "x x x x x x _ _ _ _ _ _ _ x x x x x x"
        "x x x x x x _ _ _ _ _ _ _ x x x x x x"
        "x x x x x x x x x _ x x x x x x x x x"
        "x x x x x _ x x x _ x x x _ x x x x x"
      ];
      name = "LAYOUT_glove80";
      variant = "zmk";
    };
  };
}
