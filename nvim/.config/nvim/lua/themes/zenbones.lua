vim.pack.add({
    "https://github.com/zenbones-theme/zenbones.nvim"
})

vim.g.zenburned_solid_line_nr = false
vim.g.zenwritten_solid_line_nr = false
vim.g.zenbones_solid_line_nr = false
vim.g.zenbones_italic_strings = false
vim.g.zenbones_italic_comments = false
vim.g.zenwritten_italic_strings = false
vim.g.zenwritten_italic_comments = false
vim.g.zenburned_italic_comments = false
vim.g.zenburned_italic_strings = false
vim.g.zenbones_transparent_background = true
vim.g.zenwritten_transparent_background = true
vim.g.zenburned_transparent_background = true

vim.api.nvim_create_autocmd("ColorScheme", {
    pattern = "*",
    callback = function()
        local hl_groups = vim.fn.getcompletion("", "highlight")
        for _, group in ipairs(hl_groups) do
            local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
            if hl.italic then
                hl.italic = nil
                vim.api.nvim_set_hl(0, group, hl)
            end
        end
    end,
})

vim.cmd("colo zenbones")
