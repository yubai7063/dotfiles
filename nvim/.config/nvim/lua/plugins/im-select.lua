return {
  "keaising/im-select.nvim",
  -- 仅在 macOS 且已安装 macism 时启用，避免跨平台报错
  cond = function()
    return vim.fn.has("mac") == 1 and vim.fn.executable("macism") == 1
  end,
  opts = {
    -- 普通模式默认使用的英文输入法（macOS 系统 ABC）
    default_im_select = "com.apple.keylayout.ABC",
    default_command = "macism",
    -- 进入 Neovim、切回窗口、离开插入/命令行模式时自动切回英文
    set_default_events = { "VimEnter", "FocusGained", "InsertLeave", "CmdlineLeave" },
    -- 进入插入模式时默认保持英文；若想自动恢复上次离开插入模式时的输入法，改为 { "InsertEnter" }
    set_previous_events = {},
    keep_quiet_on_no_binary = true,
    -- 异步切换，避免退出插入模式时阻塞卡顿
    async_switch_im = true,
  },
}
