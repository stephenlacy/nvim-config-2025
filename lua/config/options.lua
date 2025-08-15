-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- disable all animations
vim.g.snacks_animate = false
-- ensure formatter files exist
vim.g.lazyvim_prettier_needs_config = true

-- make lsp faster
vim.lsp.set_log_level("off")

-- :new splits on top
vim.opt.splitbelow = false

-- wrap lines
vim.opt.wrap = true

-- case insensitive search
vim.opt.ignorecase = false

-- show code blocks in markdown
vim.opt.conceallevel = 0

vim.g.lazyvim_picker = "fzf"
-- vim.g.lazyvim_rust_diagnostics = "bacon-ls"

-- show diagnostics in hover window
vim.diagnostic.config({
  virtual_text = true,
})
vim.o.updatetime = 250
vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
  group = vim.api.nvim_create_augroup("float_diagnostic", { clear = true }),
  callback = function()
    vim.diagnostic.open_float(nil, { focus = false })
  end,
})
