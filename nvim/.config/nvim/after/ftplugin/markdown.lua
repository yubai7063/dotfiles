-- 中英文混排时关闭 linebreak，避免在英文后的空格处提前折行留下大片空白
vim.opt_local.linebreak = false

-- 折行状态下，单按 j/k 按视觉行移动，带数字前缀（如 5j）时仍按真实行跳转
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { buffer = true, expr = true, silent = true })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { buffer = true, expr = true, silent = true })
