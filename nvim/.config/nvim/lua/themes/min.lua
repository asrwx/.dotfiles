vim.pack.add({
    "https://github.com/dybdeskarphet/min.nvim"
})

require("min").setup({
	flavor = "monokai", -- Available values: "gruvbox", "monokai", "kanagawa"
	transparent = false, -- Sets all the major background values to 'none'
	italic_comments = false, -- Italic comments
	italic_functions = true, -- Italic functions and methods
	contrast = "low", -- Available values: "high", "low"
	theme = "dark", -- Available values: "dark", "light"
	accent = "red", -- Changes the definition (functions, structs etc.) colors. Available values: "red", "orange", "yellow", "green", "cyan", "blue", "magenta"
    semantic_highlights = true, -- Uses LSP semantic highlighting, disable this if you want the highlights of =< 0.3.1
    terminal_colors = true, -- Replaces the terminal's ANSI colors with color scheme's
    markdown_docstring = {
        python = false, -- Only available filetype for now
    }, -- Highlights docstring content as markdown
    extend = {
        todotxt = true, -- Extends todo.txt syntax highlighting with markdown_inline (only available filetype for now)
    }, -- Extends the syntax highlighting in numerous ways
	overrides = {
      Type = { fg = '#83a598' }, -- Hex override
      -- ['Type'] = { link = '@function.method.call' }, -- Link to another group
	},
})

-- Activates the colorscheme
vim.cmd.colorscheme('min')
