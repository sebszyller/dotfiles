return {
    "zbirenbaum/copilot.lua",
    version = "3.2.2",
    event = "LspAttach",
    dependencies = {
        { "fang2hou/blink-copilot", commit = "7ad8209b2f880a2840c94cdcd80ab4dc511d4f39" },
    },
    cmd = "Copilot",
    config = function()
        require("copilot").setup({
            copilot_model = "gpt-41-copilot",
            panel = { enabled = false },
            suggestion = { enabled = false },
            filetypes = {
                tex = false,
                latex = false,
                plaintex = false,
            },
        })
    end,
}
