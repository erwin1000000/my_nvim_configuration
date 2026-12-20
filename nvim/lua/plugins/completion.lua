return {
  "saghen/blink.cmp",
  version = "1.*",          -- uses prebuilt binaries, no compiling needed
  event = "InsertEnter",    -- only load when you start typing
  opts = {
    keymap = { preset = "enter" },
    sources = {
      default = { "lsp", "path", "buffer" },
    },
    completion = {
      documentation = { auto_show = true },
    },
  },
}
