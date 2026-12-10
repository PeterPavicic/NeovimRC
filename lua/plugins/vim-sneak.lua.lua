---@type LazySpec
return {
  enabled = true,
  "justinmk/vim-sneak",
  lazy = false,

  init = require("config.vim-sneak").init,
  config = require("config.vim-sneak").config,
}
