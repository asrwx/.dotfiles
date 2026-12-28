vim.pack.add({ 'https://github.com/mcncl/alabaster.nvim' })

require('alabaster').setup({
  style = "dark",             -- "light" or "dark"; nil follows 'background'
  transparent = false,     -- don't set a background colour
  italic_comments = false,
})

vim.cmd.colorscheme('alabaster')
