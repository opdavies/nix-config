return {
  s("dev", t("__Under development...__")),

  s("source", fmta([[
    [source<options>]
    ----
    <finish>
    ----
  ]], { finish = i(0), options = i(1) })),
}
