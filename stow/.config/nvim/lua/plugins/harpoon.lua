return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = "BufReadPre",
    config = function()
        local harpoon = require("harpoon")
        harpoon:setup({
            settings = {
                save_on_toggle = true,
                sync_on_ui_close = true,
            },
        })

        harpoon:extend({
            UI_CREATE = function(cx)
                for i = 1, 9 do
                    vim.keymap.set("n", tostring(i), function()
                        harpoon.ui:save()
                        harpoon.ui:close_menu()
                        harpoon:list():select(i)
                    end, {
                        buffer = cx.bufnr,
                        silent = true,
                        desc = "Harpoon " .. i,
                    })
                end
            end,
        })

        local function add()
            harpoon:list():add()
            vim.api.nvim_echo({
                { "(Harpoon) added " .. vim.fn.expand("%:t"), "DiagnosticInfo" },
            }, false, {})
        end

        local function remove()
            harpoon:list():remove()
            vim.api.nvim_echo({
                { "(Harpoon) removed " .. vim.fn.expand("%:t"), "DiagnosticInfo" },
            }, false, {})
        end

        local opts = { noremap = true, silent = true }

        -- stylua: ignore start
        Globals.map("n", ";f", "<C-^>",                                                     Globals.extend(opts, { desc = "Last buffer" }))
        Globals.map("n", ";q", ":bp|bd #<CR>",                                              Globals.extend(opts, { desc = "Close buffer" }))
        Globals.map("n", ";Q", ":bp|bd! #<CR>",                                             Globals.extend(opts, { desc = "Close buffer (discard)" }))
        Globals.map("n", ";a", add,                                                         Globals.extend(opts, { desc = "Harpoon add" }))
        Globals.map("n", ";d", remove,                                                      Globals.extend(opts, { desc = "Harpoon remove" }))
        Globals.map("n", ";h", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, Globals.extend(opts, { desc = "Harpoon menu" }))

        for i = 1, 9 do
            Globals.map("n", ";" .. i, function() harpoon:list():select(i) end,
                Globals.extend(opts, { desc = "Harpoon " .. i }))
        end
        -- stylua: ignore end
    end,
}
