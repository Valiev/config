return {
  -- TREESITTER
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    config = function()
      -- nvim-treesitter v0.9+ removed the configs module.
      -- Highlighting is built-in to Neovim 0.10+.
      -- Just install the parsers we need.
      require('nvim-treesitter.install').install({ "c", "lua", "rust", "python", "json", "go" })
    end,
  },
 -- LSP
 { "nvimtools/none-ls.nvim" },
 {
      'hrsh7th/nvim-cmp',
      config = function ()
        -- start
        local cmp = require('cmp')
        -- local lspkind = require('lspkind')
        local M = cmp.mapping
        vim.opt.completeopt = "menu,menuone,noselect"
        cmp.setup({
          sources = cmp.config.sources({
            { name = 'nvim_lsp' },
            -- { name = 'fuzzy_buffer' },
            {
              name = 'buffer',
              option = {
                get_bufnrs = function()
                  return vim.api.nvim_list_bufs()
                end
              }
            },
            { name = 'path' },
          }),
          mapping = M.preset.insert({
            ["<C-k>"] = M.select_prev_item(),
            ["<C-j>"] = M.select_next_item(),
            ["<C-p>"] = M.complete(),
            ["<C-h>"] = M.abort(),
            ["<C-l>"] = M.confirm({ select = true })
          }),
          -- formatting = {
            --   format = lspkind.cmp_format({
              --     mode = 'symbol', -- show only symbol annotations
              --     maxwidth = 50, -- prevent the popup from showing more than provided characters (e.g 50 will not show more than 50 characters)
              --     ellipsis_char = '...',
              --     -- when popup menu exceed maxwidth, the truncated part would show ellipsis_char instead (must define maxwidth first)
              --   })
              -- }
            })


            -- end
          end
 },
 {
   'VonHeikemen/lsp-zero.nvim',
   dependencies = {
     -- LSP Support
     {'neovim/nvim-lspconfig'},
     {'williamboman/mason.nvim'},
     {'williamboman/mason-lspconfig.nvim'},

      -- Autocompletion
      {'hrsh7th/nvim-cmp'},
      {'hrsh7th/cmp-buffer'},
      {'hrsh7th/cmp-path'},
      {'saadparwaiz1/cmp_luasnip'},
      -- {'glepnir/lspsaga.nvim'},
      {'onsails/lspkind.nvim'},
      {'hrsh7th/cmp-nvim-lsp'},
      {'hrsh7th/cmp-nvim-lua'},

      -- Snippets
      {'L3MON4D3/LuaSnip'},
      {'rafamadriz/friendly-snippets'},
    }
  },
  {
    'romgrk/fzy-lua-native',
    build = 'make'
  },
  { 'hrsh7th/nvim-cmp' },
  {
    'tzachar/cmp-fuzzy-buffer',
    dependencies = {
      'hrsh7th/nvim-cmp',
      'tzachar/fuzzy.nvim'
    }
  },
  {
    'akinsho/toggleterm.nvim',
    config = function()
      require('toggleterm').setup({})
    end
  },
  {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-neotest/nvim-nio",
    "nvim-lua/plenary.nvim",
    "antoinemadec/FixCursorHold.nvim",
    "nvim-treesitter/nvim-treesitter",
    "nvim-neotest/neotest-python"
    }
  },
}
