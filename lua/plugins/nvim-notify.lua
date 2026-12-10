vim.pack.add({ "https://github.com/rcarriga/nvim-notify" })

require("notify").setup({
	timeout = 1000,
	background_colour = "#000000",
})
