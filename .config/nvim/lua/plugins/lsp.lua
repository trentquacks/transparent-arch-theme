return {
	-- Package manager for LSP servers, linters, and formatters
	{
		"williamboman/mason.nvim",
		opts = {},
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = {
				"basedpyright",
			},
		},
	},

	-- Rich UI for LSP (hover, definitions, breadcrumbs)
	{
		"nvimdev/lspsaga.nvim",
		event = "LspAttach",
		opts = {
			symbol_in_winbar = {
				enable = false,
			},
			lightbulb = {
				enable = false,
			},
		},
	},

	-- Java LSP
	{
		'nvim-java/nvim-java',
		ft = "java",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			require('java').setup()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			vim.lsp.config("jdtls", {
				capabilities = capabilities,
				root_markers = {
					{ "mvnw", "gradlew", "settings.gradle", "settings.gradle.kts", ".git" },
					{ "build.xml", "pom.xml", "build.gradle", "build.gradle.kts", ".project", ".classpath" },
				},
			})
			vim.lsp.enable("jdtls")
		end
	},

	-- Neovim LSP Client Configurations
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason-lspconfig.nvim",
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			vim.lsp.config("basedpyright", {
				capabilities = capabilities,
				settings = {
					basedpyright = {
						analysis = {
							typeCheckingMode = "off",
							reportMissingSuperCall = false,
						},
					},
				},
			})
		end,
	},

	-- Go LSP
	{
		"ray-x/go.nvim",
		dependencies = {  -- optional packages
			"hrsh7th/cmp-nvim-lsp",
			"ray-x/guihua.lua",
			"neovim/nvim-lspconfig",
			{ "nvim-treesitter/nvim-treesitter", branch = 'main' }, -- optional for master version
		},
		opts = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			local format_sync_grp = vim.api.nvim_create_augroup("GoFormat", {})
			vim.api.nvim_create_autocmd("BufWritePre", {
				pattern = "*.go",
				callback = function()
					require('go.format').goimports()
				end,
				group = format_sync_grp,
			})
			return {
				lsp_cfg = {capabilities = capabilities},
				lsp_inlay_hints = {
					enable = false, -- <-- Add this line
				},
				-- lsp_keymaps = false,
				-- other options
			}
		end,
		event = {"CmdlineEnter"},
		ft = {"go", 'gomod'},
		build = ':lua require("go.install").update_all_sync()' -- if you need to install/update all binaries
	},

	-- Autocompletion Engine (nvim-cmp)
	{
		"hrsh7th/nvim-cmp",
		event = { "InsertEnter", "CmdlineEnter" },
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-cmdline",
			"hrsh7th/cmp-vsnip",
			"hrsh7th/vim-vsnip",
		},
		config = function()
			local cmp = require("cmp")

			cmp.setup({
				snippet = {
					expand = function(args)
						vim.fn["vsnip#anonymous"](args.body)
					end,
				},
				mapping = cmp.mapping.preset.insert({
					["<C-b>"] = cmp.mapping.scroll_docs(-4),
					["<C-f>"] = cmp.mapping.scroll_docs(4),
					["<C-Space>"] = cmp.mapping.complete(),
					["<C-e>"] = cmp.mapping.abort(),
					["<CR>"] = cmp.mapping.confirm({ select = true }),
				}),
				sources = cmp.config.sources({
					{ name = "nvim_lsp" },
					{ name = "vsnip" },
				}, {
					{ name = "buffer" },
				}),
			})

			-- Buffer completion for search (`/` and `?`)
			cmp.setup.cmdline({ "/", "?" }, {
				mapping = cmp.mapping.preset.cmdline(),
				sources = {
					{ name = "buffer" },
				},
			})

			-- Path & cmdline completion for `:` commands
			cmp.setup.cmdline(":", {
				mapping = cmp.mapping.preset.cmdline(),
				sources = cmp.config.sources({
					{ name = "path" },
				}, {
					{ name = "cmdline" },
				}),
				matching = { disallow_symbol_nonprefix_matching = false },
			})
		end,
	},
}

