vim.filetype.add {
  extension = {
    inc = "php",
    install = "php",
    module = "php",
    neon = "yaml",
    pcss = "scss",
    tf = "terraform",
    theme = "php",
  },

  filename = {
    ["composer.lock"] = "json",
  },

  pattern = {
    [".*%.neon%.dist"] = "yaml",
  },
}
