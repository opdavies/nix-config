require("luasnip.session.snippet_collection").clear_snippets "php"

local ls = require "luasnip"

local i = ls.insert_node
local s = ls.snippet

local fmta = require("luasnip.extras.fmt").fmta

ls.add_snippets("php", {
  s(
    "prif",
    fmta(
      [[
      private function <>(<>): <> {
        <>
      }
      ]],
      { i(1), i(2), i(3), i(0) }
    )
  ),

  s(
    "prof",
    fmta(
      [[
      protected function <>(<>): <> {
        <>
      }
      ]],
      { i(1), i(2), i(3), i(0) }
    )
  ),

  s(
    "pubf",
    fmta(
      [[
      public function <>(<>): <> {
        <>
      }
      ]],
      { i(1), i(2), i(3), i(0) }
    )
  ),

  s(
    "test",
    fmta(
      [[
      public function test<>(): void {
        <>
      }
      ]],
      { i(1), i(0) }
    )
  ),

  s(
    "testan",
    fmta(
      [[
      /** @test */
      public function <>(): void {
        <>
      }
      ]],
      { i(1), i(0) }
    )
  ),

  s(
    "testat",
    fmta(
      [[
      [#Test]
      public function <>(): void {
        <>
      }
      ]],
      { i(1), i(0) }
    )
  ),
})
