return {
    {
         "shaunsingh/solarized.nvim",
	 lazy = false,
	 config = function()
	     -- load the colorscheme
	     vim.cmd([[colorscheme solarized]])

	     -- The theme defines the diff groups with 'reverse', which paints every
	     -- character in the background colour and therefore hides syntax
	     -- highlighting in diffs (e.g. in diffview.nvim). Use light tinted
	     -- backgrounds instead so the foreground stays with the syntax/treesitter
	     -- highlighting. The tints are light because the terminal background
	     -- shows through (see g:solarized_disable_background).
	     local diff_highlights = {
	         DiffAdd =    { bg = '#d7ecc0' },
	         DiffChange = { bg = '#d4e6f1' },
	         DiffDelete = { bg = '#f2d4d0', fg = '#93a1a1' },
	         DiffText =   { bg = '#b6e08a' },
	     }
	     for group, settings in pairs(diff_highlights) do
	         vim.api.nvim_set_hl(0, group, settings)
	     end
         end,
    }
}
