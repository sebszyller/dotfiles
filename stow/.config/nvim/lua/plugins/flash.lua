return {
    "folke/flash.nvim",
    commit = "5f0f270fdc7c5b0c21d903ee85b9cb06f2ac636a",
    event = "VeryLazy",
    config = function()
        require("flash").setup({
            jump = {
                nohlsearch = true,
                autojump = true,
            },
            highlight = { backdrop = false },
            modes = {
                char = { enabled = false },
                search = { enabled = false },
            },
        })
        -- stylua: ignore
		Globals.map( { "n", "x", "o" }, "m", "<CMD>lua require('flash').jump()<CR>", { noremap = true, silent = true, desc = "Jump" })
    end,
}
