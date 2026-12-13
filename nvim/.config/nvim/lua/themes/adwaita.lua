vim.pack.add({
    "https://github.com/Mofiqul/adwaita.nvim"
})

-- Lua:
vim.g.adwaita_darker = true -- for darker version
vim.g.adwaita_disable_cursorline = true -- to disable cursorline
vim.g.adwaita_transparent = true -- makes the background transparent

-- vim.api.nvim_create_autocmd("ColorScheme", {
--     pattern = "adwaita",
--     callback = function()
--         local hl_groups = vim.fn.getcompletion("", "highlight")
--         for _, group in ipairs(hl_groups) do
--             local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
--             if hl.bold then
--                 hl.bold = nil
--                 vim.api.nvim_set_hl(0, group, hl)
--             end
--         end
--     end,
-- })

vim.cmd([[colorscheme adwaita]])
