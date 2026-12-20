vim.pack.add({
    "https://github.com/zenbones-theme/zenbones.nvim"
})

vim.g.zenbones_solid_line_nr = false
vim.g.zenbones_italic_comments = true
vim.g.zenbones_italic_strings = true
vim.g.zenbones_transparent_background = true

-- vim.api.nvim_create_autocmd("ColorScheme", {
--     pattern = "zenbones",
--     callback = function()
--         local hl_groups = vim.fn.getcompletion("", "highlight")
--         for _, group in ipairs(hl_groups) do
--             local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
--             if hl.italic then
--                 hl.italic = nil
--                 vim.api.nvim_set_hl(0, group, hl)
--             end
--         end
--     end,
-- })

vim.cmd("colo zenbones")
