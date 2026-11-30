return {
	{
		"folke/tokyonight.nvim",
		lazy = false,    -- Load immediately on startup
		priority = 1000, -- Load before any other UI plugins
		opts = {
			style = "moon", 
			transparent = true,
			styles = {
				sidebars = "transparent",
				floats = "transparent",
			},
			on_highlights = function(hl, c)
				hl.StatusLine = {bg = "NONE", fg = c.fg_sidebar }
				hl.StatusLineNC = {bg = "NONE", fg = c.fg_gutter }
			end,
		},
		config = function(_, opts)
			require("tokyonight").setup(opts)
			vim.cmd.colorscheme("tokyonight-moon")
		end,
	},

	-- Indent guide lines
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		opts = {},
	},

	-- intro  
	{
		"jesseleite/nvim-startled",
		lazy = false,
		priority = 500,
		config = function()
			require("startled").setup(require("startled_conf"))
		end,
	},

	-- Scope buffers to tabs
	{
		"tiagovla/scope.nvim",
		opts = {},
	},

	-- Tabline (Tabby)
	{
		"nanozuki/tabby.nvim",
		lazy = false, -- Load immediately on startup so the tabline is always visible
		dependencies = { "folke/tokyonight.nvim" },
		config = function()
			-- Dynamically extract Tokyo Night palette
			local c = require("tokyonight.colors").setup()

			local theme = {
				fill        = { fg = c.fg_dark, bg = "NONE" },
				head        = { fg = "white",    bg = "NONE", style = "bold" },
				current_tab = { fg = c.black,   bg = c.blue, style = "bold" },
				tab         = { fg = c.fg_dark, bg = "NONE", style = "italic" },
				win         = { fg = c.fg_dark, bg = "NONE" },
				tail        = { fg = "white",    bg = "NONE", style = "italic" },
			}

			require("tabby.tabline").set(function(line)
				return {
					{
						{ "   ", hl = theme.head },
					},
					line.tabs().foreach(function(tab)
						local hl = tab.is_current() and theme.current_tab or theme.tab
						return {
							" ",
							tab.in_jump_mode() and tab.jump_key() or {
								tab.is_current() and "" or "󰆣",
								tab.number(),
								tab.name(),
								tab.close_btn(""),
								margin = " ",
							},
							" ",
							hl = hl,
						}
					end),
					line.spacer(),
					line.wins_in_tab(line.api.get_current_tab()).foreach(function(win)
						return {
							win.is_current() and "" or "",
							win.buf_name(),
							hl = theme.win,
							margin = " ",
						}
					end),
					{
						{ "  ", hl = theme.tail },
					},
					hl = theme.fill,
				}
			end)
		end,
		keys = {
			{ "<leader><F2>", ":Tabby rename_tab ", desc = "Rename tab" },
			{ "<leader>c", "<cmd>Tabby jump_to_tab<CR>", desc = "Jump to tab" },
		},
	},
  }
