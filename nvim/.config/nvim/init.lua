-- 设置 Leader 键（必须在加载插件前设置）
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.basic")
require("config.keymaps")
require("config.lazy_nvim")
