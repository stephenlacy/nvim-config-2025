-- since this is just an example spec, don't actually load anything here and return an empty spec
-- stylua: ignore
-- if true then return {} end



return {
    { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
    { "nvim-tree/nvim-tree.lua" },
    { "junegunn/fzf", run = "./install --bin" },
    { "junegunn/fzf" },
    { "jremmen/vim-ripgrep" },
    { "ibhagwan/fzf-lua" },
    { "saghen/blink.cmp",
      ---@module 'blink.cmp'
      ---@type blink.cmp.Config
      opts = {
        -- snippets = { enabled = false },
        signature = { enabled = false },
        keymap = { preset = "super-tab" },
        completion = { documentation = { auto_show = true } },
      }
    },
    {
      "zbirenbaum/copilot.lua",
      opts = {
      copilot_model = "anthropic:claude-3-5-sonnet",
        suggestion = {
          enabled = true,
          auto_trigger = true,
          debounce = 75,
          keymap = {
            accept_word = false,
            accept_line = false,
            accept = "<S-Tab>",
          },
        },
      },
    },
    {
      "nvim-lualine/lualine.nvim",
      event = "VeryLazy",
      init = function()
        vim.g.lualine_laststatus = vim.o.laststatus
        if vim.fn.argc(-1) > 0 then
          -- set an empty statusline till lualine loads
          vim.o.statusline = " "
        else
          -- hide the statusline on the starter page
          vim.o.laststatus = 0
        end
      end,
      opts = function()
        -- PERF: we don't need this lualine require madness 🤷
        local lualine_require = require("lualine_require")
        lualine_require.require = require

        local icons = LazyVim.config.icons

        vim.o.laststatus = vim.g.lualine_laststatus

        local opts = {
          options = {
            theme = "auto",
            globalstatus = false,
            disabled_filetypes = { statusline = { "dashboard", "alpha", "ministarter", "snacks_dashboard" } },
          },
          sections = {
            lualine_a = { "mode" },
            -- lualine_b = { "branch" },
            lualine_b = { },

            lualine_c = {
              LazyVim.lualine.root_dir(),
              {
                "diagnostics",
                symbols = {
                  error = icons.diagnostics.Error,
                  warn = icons.diagnostics.Warn,
                  info = icons.diagnostics.Info,
                  hint = icons.diagnostics.Hint,
                },
              },
              { "filename", path = 1 },
            },
            lualine_x = {
              Snacks.profiler.status(),
              -- stylua: ignore
              {
                function() return require("noice").api.status.command.get() end,
                cond = function() return package.loaded["noice"] and require("noice").api.status.command.has() end,
                color = function() return { fg = Snacks.util.color("Statement") } end,
              },
              -- stylua: ignore
              {
                function() return require("noice").api.status.mode.get() end,
                cond = function() return package.loaded["noice"] and require("noice").api.status.mode.has() end,
                color = function() return { fg = Snacks.util.color("Constant") } end,
              },
              -- stylua: ignore
              {
                function() return "  " .. require("dap").status() end,
                cond = function() return package.loaded["dap"] and require("dap").status() ~= "" end,
                color = function() return { fg = Snacks.util.color("Debug") } end,
              },
              -- stylua: ignore
              {
                require("lazy.status").updates,
                cond = require("lazy.status").has_updates,
                color = function() return { fg = Snacks.util.color("Special") } end,
              },
              {
                "diff",
                symbols = {
                  added = icons.git.added,
                  modified = icons.git.modified,
                  removed = icons.git.removed,
                },
                source = function()
                  local gitsigns = vim.b.gitsigns_status_dict
                  if gitsigns then
                    return {
                      added = gitsigns.added,
                      modified = gitsigns.changed,
                      removed = gitsigns.removed,
                    }
                  end
                end,
              },
            },
            lualine_y = {
              { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
              { "progress", separator = " ", padding = { left = 1, right = 0 } },
              { "location", padding = { left = 0, right = 1 } },
            },
            lualine_z = {
              -- function()
              --   return " " .. os.date("%R")
              -- end,
            },
          },
          inactive_sections = {
            lualine_a = {},
            lualine_b = {},
            lualine_c = { { "filename", file_status = true, path = 1 } },
            lualine_x = {"fileforma", "filetype"},
            lualine_y = {},
            lualine_z = {}
          },
          extensions = { "neo-tree", "lazy", "fzf" },
        }

        -- do not add trouble symbols if aerial is enabled
        -- And allow it to be overriden for some buffer types (see autocmds)
        if vim.g.trouble_lualine and LazyVim.has("trouble.nvim") then
          local trouble = require("trouble")
          local symbols = trouble.statusline({
            mode = "symbols",
            groups = {},
            title = false,
            filter = { range = true },
            format = "{kind_icon}{symbol.name:Normal}",
            hl_group = "lualine_c_normal",
          })
          table.insert(opts.sections.lualine_c, {
            symbols and symbols.get,
            cond = function()
              return vim.b.trouble_lualine ~= false and symbols.has()
            end,
          })
        end

        return opts
      end,
    },
    -- {
    --   "pmizio/typescript-tools.nvim",
    --   dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
    --   opts = {
    --     separate_diagnostic_server = false,
    --   },
    -- },
    {
      "neovim/nvim-lspconfig",
      opts = {
        -- everything is disabled as we are using typescript-tools
        inlay_hints = { enabled = false },
        servers = {
          -- go_tsc = {
          --   cmd = { '/opt/homebrew/bin/tsc', 'lsp'},
          --   filetypes = 'typescript',
          --   name = 'go_tsc',
          --   enabled = true,
          -- },
          denols = {
            enabled = false
          },
          ts_ls = {
            enabled = false
          },
          vtsls = {
            enabled = true
          },
          clangd = {
            enabled = true,
          },
          rust_analyzer = {
            mason = false,
          },
        }
      }
    },
    {
      "nvim-treesitter/nvim-treesitter",
      opts = {
        ensure_installed = {
            "bash",
            "c",
            "diff",
            "html",
            "javascript",
            "jsdoc",
            "json",
            "jsonc",
            "lua",
            "luadoc",
            -- "markdown",
            -- "markdown_inline",
            "printf",
            "python",
            "query",
            "regex",
            "rust",
            "hcl",
            "terraform",
            "ron",
            "toml",
            "tsx",
            "typescript",
            "vim",
            "vimdoc",
            "xml",
            "yaml",
          },
      },
    },
    {
        "goolord/alpha-nvim",
        event = "VimEnter",
        enabled = true,
        init = false,
        opts = function()
          local dashboard = require("alpha.themes.dashboard")
          local logo = [[
              
          ]]

          dashboard.section.header.val = vim.split(logo, "\n")
          -- stylua: ignore
          dashboard.section.buttons.val = {
            dashboard.button("f", " " .. " Find file",       "<cmd> lua LazyVim.pick()() <cr>"),
            dashboard.button("n", " " .. " New file",        [[<cmd> ene <BAR> startinsert <cr>]]),
            dashboard.button("r", " " .. " Recent files",    [[<cmd> lua LazyVim.pick("oldfiles")() <cr>]]),
            dashboard.button("g", " " .. " Find text",       [[<cmd> lua LazyVim.pick("live_grep")() <cr>]]),
            dashboard.button("c", " " .. " Config",          "<cmd> lua LazyVim.pick.config_files()() <cr>"),
            dashboard.button("s", " " .. " Restore Session", [[<cmd> lua require("persistence").load() <cr>]]),
            dashboard.button("x", " " .. " Lazy Extras",     "<cmd> LazyExtras <cr>"),
            dashboard.button("l", "󰒲 " .. " Lazy",            "<cmd> Lazy <cr>"),
            dashboard.button("q", " " .. " Quit",            "<cmd> qa <cr>"),
          }
          for _, button in ipairs(dashboard.section.buttons.val) do
            button.opts.hl = "AlphaButtons"
            button.opts.hl_shortcut = "AlphaShortcut"
          end
          dashboard.section.header.opts.hl = "AlphaHeader"
          dashboard.section.buttons.opts.hl = "AlphaButtons"
          dashboard.section.footer.opts.hl = "AlphaFooter"
          dashboard.opts.layout[1].val = 8
          return dashboard
        end,
        config = function(_, dashboard)
          -- close Lazy and re-open when the dashboard is ready
          if vim.o.filetype == "lazy" then
            vim.cmd.close()
            vim.api.nvim_create_autocmd("User", {
              once = true,
              pattern = "AlphaReady",
              callback = function()
                require("lazy").show()
              end,
            })
          end

          require("alpha").setup(dashboard.opts)

          vim.api.nvim_create_autocmd("User", {
            once = true,
            pattern = "LazyVimStarted",
            callback = function()
              local stats = require("lazy").stats()
              local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
              dashboard.section.footer.val = "⚡ Neovim loaded "
                .. stats.loaded
                .. "/"
                .. stats.count
                .. " plugins in "
                .. ms
                .. "ms"
              pcall(vim.cmd.AlphaRedraw)
            end,
          })
        end,
      },
}

-- every spec file under the "plugins" directory will be loaded automatically by lazy.nvim
--
-- In your plugin files, you can:
-- * add extra plugins
-- * disable/enabled LazyVim plugins
-- * override the configuration of LazyVim plugins
-- return {
--     -- add gruvbox
--     { "ellisonleao/gruvbox.nvim" },

--     -- Configure LazyVim to load gruvbox
--     {
--         "LazyVim/LazyVim",
--         opts = {
--             colorscheme = "gruvbox",
--         },
--     },

--     -- change trouble config
--     {
--         "folke/trouble.nvim",
--         -- opts will be merged with the parent spec
--         opts = { use_diagnostic_signs = true },
--     },

--     -- disable trouble
--     { "folke/trouble.nvim",      enabled = false },

--     -- override nvim-cmp and add cmp-emoji
--     {
--         "hrsh7th/nvim-cmp",
--         dependencies = { "hrsh7th/cmp-emoji" },
--         ---@param opts cmp.ConfigSchema
--         opts = function(_, opts)
--             table.insert(opts.sources, { name = "emoji" })
--         end,
--     },

--     -- change some telescope options and a keymap to browse plugin files
--     {
--         "nvim-telescope/telescope.nvim",
--         keys = {
--             -- add a keymap to browse plugin files
--             -- stylua: ignore
--             {
--                 "<leader>fp",
--                 function() require("telescope.builtin").find_files({ cwd = require("lazy.core.config").options.root }) end,
--                 desc = "Find Plugin File",
--             },
--         },
--         -- change some options
--         opts = {
--             defaults = {
--                 layout_strategy = "horizontal",
--                 layout_config = { prompt_position = "top" },
--                 sorting_strategy = "ascending",
--                 winblend = 0,
--             },
--         },
--     },

--     -- add pyright to lspconfig
--     {
--         "neovim/nvim-lspconfig",
--         ---@class PluginLspOpts
--         opts = {
--             ---@type lspconfig.options
--             servers = {
--                 -- pyright will be automatically installed with mason and loaded with lspconfig
--                 pyright = {},
--             },
--         },
--     },

--     -- add tsserver and setup with typescript.nvim instead of lspconfig
--     {
--         "neovim/nvim-lspconfig",
--         dependencies = {
--             "jose-elias-alvarez/typescript.nvim",
--             init = function()
--                 require("lazyvim.util").lsp.on_attach(function(_, buffer)
--                     -- stylua: ignore
--                     vim.keymap.set("n", "<leader>co", "TypescriptOrganizeImports",
--                         { buffer = buffer, desc = "Organize Imports" })
--                     vim.keymap.set("n", "<leader>cR", "TypescriptRenameFile", { desc = "Rename File", buffer = buffer })
--                 end)
--             end,
--         },
--         ---@class PluginLspOpts
--         opts = {
--             ---@type lspconfig.options
--             servers = {
--                 -- tsserver will be automatically installed with mason and loaded with lspconfig
--                 tsserver = {},
--             },
--             -- you can do any additional lsp server setup here
--             -- return true if you don't want this server to be setup with lspconfig
--             ---@type table<string, fun(server:string, opts:_.lspconfig.options):boolean?>
--             setup = {
--                 -- example to setup with typescript.nvim
--                 tsserver = function(_, opts)
--                     require("typescript").setup({ server = opts })
--                     return true
--                 end,
--                 -- Specify * to use this function as a fallback for any server
--                 -- ["*"] = function(server, opts) end,
--             },
--         },
--     },

--     -- for typescript, LazyVim also includes extra specs to properly setup lspconfig,
--     -- treesitter, mason and typescript.nvim. So instead of the above, you can use:
--     { import = "lazyvim.plugins.extras.lang.typescript" },

--     -- add more treesitter parsers
--     {
--         "nvim-treesitter/nvim-treesitter",
--         opts = {
--             ensure_installed = {
--                 "bash",
--                 "html",
--                 "javascript",
--                 "json",
--                 "lua",
--                 "markdown",
--                 "markdown_inline",
--                 "python",
--                 "query",
--                 "regex",
--                 "tsx",
--                 "typescript",
--                 "vim",
--                 "yaml",
--             },
--         },
--     },

--     -- since `vim.tbl_deep_extend`, can only merge tables and not lists, the code above
--     -- would overwrite `ensure_installed` with the new value.
--     -- If you'd rather extend the default config, use the code below instead:
--     {
--         "nvim-treesitter/nvim-treesitter",
--         opts = function(_, opts)
--             -- add tsx and treesitter
--             vim.list_extend(opts.ensure_installed, {
--                 "tsx",
--                 "typescript",
--             })
--         end,
--     },

--     -- the opts function can also be used to change the default opts:
--     {
--         "nvim-lualine/lualine.nvim",
--         event = "VeryLazy",
--         opts = function(_, opts)
--             table.insert(opts.sections.lualine_x, {
--                 function()
--                     return "😄"
--                 end,
--             })
--         end,
--     },

--     -- or you can return new options to override all the defaults
--     {
--         "nvim-lualine/lualine.nvim",
--         event = "VeryLazy",
--         opts = function()
--             return {
--                 --[[add your custom lualine config here]]
--             }
--         end,
--     },

--     -- use mini.starter instead of alpha
--     { import = "lazyvim.plugins.extras.ui.mini-starter" },

--     -- add jsonls and schemastore packages, and setup treesitter for json, json5 and jsonc
--     { import = "lazyvim.plugins.extras.lang.json" },

--     -- add any tools you want to have installed below
--     {
--         "williamboman/mason.nvim",
--         opts = {
--             ensure_installed = {
--                 "stylua",
--                 "shellcheck",
--                 "shfmt",
--                 "flake8",
--             },
--         },
--     },
-- }
