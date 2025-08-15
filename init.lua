-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

require("nvim-tree").setup({
  --[[ sort = {
    sorter = "case_sensitive",
  }, ]]
  on_attach = function(bufnr)
    local api = require("nvim-tree.api")
    local function opts(desc)
      return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
    end
    api.config.mappings.default_on_attach(bufnr)

    vim.keymap.set("n", "s", api.node.open.vertical, opts("Open: Vertical Split"))
    vim.keymap.set("n", "i", api.node.open.horizontal, opts("Open: Horizontal Split"))
    vim.keymap.set("n", "<Tab>", "<c-w>w", opts("navigate to next window"))
  end,
  diagnostics = {
    enable = true,
  },
  view = {
    width = 30,
  },
  renderer = {
    group_empty = true,
  },
  filters = {
    dotfiles = true,
  },
  actions = {
    open_file = {
      window_picker = {
        enable = false,
      },
    },
  },
})

require("fzf-lua").setup({
  grep = {
    grep_opts = "--binary-files=without-match --line-number --recursive --color=auto --perl-regexp -e",
    rg_opts = "--column --line-number --no-heading --color=always --ignore --hidden -g '!{.git/,game/*,ue4/*,.git/*,yarn.lock,package-lock.json,pnpm-lock.yaml}' --smart-case --max-columns=4096 -e",
  },
})
