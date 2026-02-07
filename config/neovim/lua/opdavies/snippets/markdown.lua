-- How to use the same snippets in txt or adoc files? Custom filetype?

require("luasnip.session.snippet_collection").clear_snippets "markdown"

local ls = require "luasnip"

local s = ls.snippet
local t = ls.text_node

local fmta = require("luasnip.extras.fmt").fmta

ls.add_snippets("markdown", {
  s("do", t "Drupal.org"),
  s("drupalorg", t "https://www.drupal.org/u/opdavies"),

  s(
    "email",
    fmta(
      [[
      Thanks,

      Oliver

      Oliver Davies
      https://www.oliverdavies.uk
      https://www.drupal.org/u/opdavies
  ]],
      {}
    )
  ),

  s("forgejo", t "https://git.oliverdavies.uk"),
  s("gh", t "GitHub"),
  s("github", t "https://github.com/opdavies"),
  s("od", t "Oliver Davies"),
  s("opd", t "opdavies"),
  s("ss", t "SystemSeed"),
  s("tfw", t "Transport for Wales"),
  s("website", t "https://www.oliverdavies.uk"),
})
