vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
	-- Packer can manage itself
	use 'wbthomason/packer.nvim'
	use {
		'nvim-telescope/telescope.nvim', tag = '0.1.8',
		-- or                            , branch = '0.1.x',
		requires = { {'nvim-lua/plenary.nvim'} }
	}
	use {
		'folke/tokyonight.nvim',
		config = function()
			require('tokyonight').setup({
				style = "moon",        -- “storm”, “night”, “day”, “moon”
				transparent = false,
				terminal_colors = true,
				styles = {
					comments = { italic = true },
					keywords = { italic = true },
					functions = {},
					variables = {},
					sidebars = "dark",
					floats = "dark",
				},
				on_colors = function(colors) end,
				on_highlights = function(highlights, colors) end,
			})

			vim.cmd([[colorscheme tokyonight]])
		end
	}
	use("nvim-treesitter/nvim-treesitter",{run = ":TSUpdate"})
	
	use "neovim/nvim-lspconfig"                -- LSP support
	use "williamboman/mason.nvim"              -- Installer
	use "williamboman/mason-lspconfig.nvim"    -- Mason <-> lspconfig bridge

	-- Completion
	use "hrsh7th/nvim-cmp"
	use "hrsh7th/cmp-nvim-lsp"
	use "hrsh7th/cmp-buffer"
	use "hrsh7th/cmp-path"
	use "hrsh7th/cmp-cmdline"

	-- Snippets
	use "L3MON4D3/LuaSnip"
	use "saadparwaiz1/cmp_luasnip"
	use "ThePrimeagen/harpoon"
end)
