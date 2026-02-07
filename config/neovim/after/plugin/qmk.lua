---@type qmk.UserConfig
local conf = {
  layout = {
    "x x x x x _ _ _ _ _ _ _ _ _ x x x x x",
    "x x x x x x _ _ _ _ _ _ _ x x x x x x",
    "x x x x x x _ _ _ _ _ _ _ x x x x x x",
    "x x x x x x _ _ _ _ _ _ _ x x x x x x",
    "x x x x x x x x x _ x x x x x x x x x",
    "x x x x x _ x x x _ x x x _ x x x x x",
  },
  name = "LAYOUT_glove80",
  variant = "zmk",
}

require("qmk").setup(conf)
