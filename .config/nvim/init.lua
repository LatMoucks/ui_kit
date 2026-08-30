-- Plugin manager (built‑in for nvim 0.12+)

-- 0. CHECKS ===========================================================================================================

-- nvim 0.12 is required for `vim.pack`.
if vim.fn.has "nvim-0.12" == 0 then
  error "[ERROR] Requires nvim 0.12"
end

-- 1. PREFS ===========================================================================================================
require 'opt'
require 'auto_cmds'

-- 2. PLUGIN INSTALLATION =============================================================================================


vim.pack.add {
  -- appearance
  "https://github.com/rebelot/kanagawa.nvim",
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/lukas-reineke/indent-blankline.nvim',
  'https://github.com/TheGLander/indent-rainbowline.nvim',

  -- navigation
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/ibhagwan/fzf-lua",

  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  "https://github.com/neovim/nvim-lspconfig", -- data only
  -- Dart/Flutter
  "https://github.com/nvim-flutter/flutter-tools.nvim",
  -- UI for flutter-tools
  "https://github.com/stevearc/dressing.nvim",
  -- debugging
  'https://github.com/mfussenegger/nvim-dap',
  'https://github.com/rcarriga/nvim-dap-ui',
  -- testing
  'https://github.com/sidlatau/neotest-dart',
  'https://github.com/nvim-neotest/neotest',
  -- dependency of nvim-dap-ui
  'https://github.com/nvim-neotest/nvim-nio',
  "https://github.com/nvim-lua/plenary.nvim",
  -- misc
  'https://github.com/stevearc/conform.nvim',
  'https://github.com/rmagatti/auto-session',
  'https://github.com/windwp/nvim-autopairs',
  -- Copilot
  'https://github.com/github/copilot.vim'
}


-- 3. PLUGIN SETUP =====================================================================================================

-- 3.a. ------------------------------------------------------------------------------------
local function scandir(directory)
  local t, popen = {}, io.popen
  local pfile = popen('ls -1 "' .. directory .. '"')
  if not pfile then return t end
  for filename in pfile:lines() do
    if filename:match("%.lua$") then
      table.insert(t, filename)
    end
  end
  pfile:close()
  return t
end

-- 2. Load each plugin config
local plugin_dir = "plugins"
local config_path = vim.fn.stdpath("config") .. "/lua/" .. plugin_dir
local files = scandir(config_path)

for _, filename in ipairs(files) do
  local plugin_name = filename:gsub("%.lua$", "")
  local module = plugin_dir .. "." .. plugin_name

  local ok, config = pcall(require, module)
  if ok and type(config) == "table" then
    -- Try to require the actual plugin and call .setup(config)
    local plugin_ok, plugin = pcall(require, plugin_name)
    if plugin_ok and type(plugin.setup) == "function" then
      plugin.setup(config)
    else
      vim.notify("Plugin '" .. plugin_name .. "' does not have a setup function", vim.log.levels.WARN)
    end
  else
    vim.notify("Failed to load config module: " .. module, vim.log.levels.ERROR)
  end
end



-- 3.a. kanagawa.nvim (colorscheme) ------------------------------------------------------------------------------------

require "kanagawa".setup { ---@type KanagawaConfig
  colors = { theme = { all = { ui = { bg_gutter = "none" } } } },
}

vim.cmd.colorscheme "kanagawa"

-- 3.c. nvim-treesitter (treesitter parser management) -----------------------------------------------------------------
require("nvim-treesitter").setup {
  ensure_installed = {
    "lua",
    "markdown",
    "markdown_inline",
    "query",
    "dart",
  },
  sync_install = false, -- don’t block startup
  auto_install = false, -- don’t try to auto-install on open
  highlight = { enable = true },
}

-- 3.d. nvim-treesitter (treesitter parser management) -----------------------------------------------------------------
local neotest = require("neotest")
neotest.setup({
  adapters = {
    require("neotest-dart")({
      command = "fvm flutter",
      use_lsp = false,
    }),
  },
})

-- 6. DEBUGGING ========================================================================================================
vim.diagnostic.config({
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

vim.g.copilot_no_tab_map = true
vim.g.copilot_assume_mapped = true
vim.g.copilot_enabled = false
vim.api.nvim_set_keymap("i", "<C-l>", 'copilot#Accept("<CR>")', { expr = true, silent = true })

-- Global variable to track Copilot state
vim.g.my_copilot_enabled = false
vim.api.nvim_create_user_command("CopilotToggle", function()
  if vim.g.my_copilot_enabled then
    vim.cmd("Copilot disable")
    vim.g.my_copilot_enabled = false
  else
    vim.cmd("Copilot enable")
    vim.g.my_copilot_enabled = true
  end
end, {})

vim.api.nvim_set_keymap("n", "<leader>ct", ":CopilotToggle<CR>", { noremap = true, silent = true })


require('dap').defaults.flutter.exception_breakpoints = {}
require('dap').defaults.fallback.exception_breakpoints = {}


-- Workaround for https://github.com/neovim/neovim/issues/37204
-- Dart LSP sends **.dart which nvim rewrites to **/**.dart (invalid)
local orig_to_lpeg = vim.glob.to_lpeg
vim.glob.to_lpeg = function(pattern)
  pattern = pattern:gsub("%*%*/%*%*", "**/*")
  return orig_to_lpeg(pattern)
end

local opts = {}
opts = require("indent-rainbowline").make_opts(opts, {
  colors = {
    0x4f4b60,
    0x475560,
    0x564c60,
  },
  color_transparency = 0.50
})

require("ibl").setup(opts)


-- 4. LSP ==============================================================================================================

-- requires lua-language-server
vim.lsp.enable {
  "lua_ls",
}

-- 5. KEYMAPS ==========================================================================================================
require 'remap'
