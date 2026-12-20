return {
  "Isrothy/neominimap.nvim",
  version = "v3.*.*",
  lazy = false,
  keys = {
    { "<leader>mm", "<cmd>Neominimap Toggle<CR>", desc = "开关全局小地图" },
    { "<leader>mf", "<cmd>Neominimap FocusToggle<CR>", desc = "聚焦/取消聚焦小地图" },
    { "<leader>mw", "<cmd>Neominimap WinToggle<CR>", desc = "开关当前窗口小地图" },
  },
  init = function()
    ---@type Neominimap.UserConfig
    vim.g.neominimap = {
      auto_enable = true,
      -- 使用 split（侧边分屏）布局，避免与 basic.lua 中的 wrap = true 冲突，也不遮挡代码文字
      -- 如偏好悬浮窗风格，可改为 "float"
      layout = "split",
      split = {
        minimap_width = 20,
        direction = "right",
      },
      exclude_filetypes = {
        "help",
        "bigfile",
        "snacks_dashboard",
        "snacks_picker_list",
      },
      -- 未安装 gitsigns.nvim，先关闭 Git 标记集成（若后续安装可改为 true）
      git = {
        enabled = false,
      },
    }
  end,
}
