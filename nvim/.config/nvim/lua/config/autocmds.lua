-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('Yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- Skeletons
-- bash
vim.api.nvim_create_autocmd('BufNewFile', {
  desc = 'copy skeleton.sh',
  group = vim.api.nvim_create_augroup('skeleton.sh', { clear = true }),
  pattern = "bash.sh",
  command = "0r ~/.config/nvim/skeletons/skeleton.sh",
})

-- html
vim.api.nvim_create_autocmd('BufNewFile', {
  desc = 'copy skeleton.html',
  group = vim.api.nvim_create_augroup('skeleton.html', { clear = true }),
  pattern = "*.html",
  command = "0r ~/.config/nvim/skeletons/skeleton.html",
})

-- md
vim.api.nvim_create_autocmd('BufNewFile', {
  desc = 'copy skeleton.md',
  group = vim.api.nvim_create_augroup('skeleton.md', { clear = true }),
  pattern = "*.md",
  command = "0r ~/.config/nvim/skeletons/skeleton.md",
})
