-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.api.nvim_set_keymap("n", "dfn", ":NvimTreeToggle <Cr>", { noremap = true })
-- vim.api.nvim_set_keymap('n', 'dff', ':NERDTreeFind <Cr>', { noremap = true})
vim.api.nvim_set_keymap("n", "dff", ":NvimTreeFindFile <Cr>", { noremap = true })

-- vim.fn.setenv(
--   "FZF_DEFAULT_COMMAND",
--   "rg --files --ignore --hidden -g '!{.git/,game/*,ue4/*,.git/*,yarn.lock,package-lock.json,pnpm-lock.yaml}'"
-- )
vim.api.nvim_set_keymap("n", "<C-p>", ":FzfLua files --layout reverse<Cr>", { noremap = true })
vim.api.nvim_set_keymap("n", "<C-l>", ":FzfLua live_grep --layout reverse<Cr>", { noremap = true })

-- remaps
vim.api.nvim_set_keymap("i", "df", "<esc>", { noremap = true })
-- vim.api.nvim_set_keymap('n', 'dfu', '<esc> :u <cr>', { noremap = true})
vim.api.nvim_set_keymap("n", "<Tab>", "<c-w>w", { noremap = true })
vim.api.nvim_set_keymap("n", "<Bslash>", "<c-w>W", { noremap = true })

-- move lines with ctrl + j/k
vim.api.nvim_set_keymap("n", "<C-j>", ":m .+1<cr>==", { noremap = true })
vim.api.nvim_set_keymap("n", "<C-k>", ":m .-2<cr>==", { noremap = true })

-- dont copy selection on paste
vim.keymap.set("x", "p", function()
  local old_reg = vim.fn.getreg('"')
  local old_reg_type = vim.fn.getregtype('"')
  vim.cmd([[normal! "_dP]])
  vim.fn.setreg('"', old_reg, old_reg_type)
end, { noremap = true, silent = true })

-- copilot
-- vim.g.copilot_no_tab_map = true
-- vim.api.nvim_set_keymap("i", "<S-Tab>", 'copilot#Accept("<CR>")', { silent = true, expr = true })

-- map ; to : to ignore shift
vim.api.nvim_set_keymap("n", ";", ":", { noremap = true })
vim.api.nvim_set_keymap("v", ";", ":", { noremap = true })

-- use enter key to clear selection
vim.api.nvim_set_keymap("n", "<Cr>", ":nohlsearch<cr>", {})

vim.opt.relativenumber = false -- disable relative line numbers
