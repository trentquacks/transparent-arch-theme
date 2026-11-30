return {
	{ "nvim-lua/plenary.nvim", lazy = true },

	-- Yazi 
	{
		"mikavilpas/yazi.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {
			yazi_floating_window_border = "none",
			floating_window_scaling_factor = 1,
		},
		keys = {
			{ "<leader>e", "<cmd>Yazi<CR>", desc = "Open Yazi" },
		},
	},

	{
		"nmac427/guess-indent.nvim",
		opts = {},
		keys = {
			{ "<leader>i", "<cmd>GuessIndent<CR>", desc = "Guess indent" },
		},
	},

	-- Fuzzy finder (Telescope)
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = {
			{ "<leader>b", "<cmd>Telescope buffers<CR>", desc = "Find open buffers" },
		},
	},

	-- Auto session restore & save
	{
		"rmagatti/auto-session",
		opts = {},
	},
}
