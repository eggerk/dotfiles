return {
    {
        'nvim-treesitter/nvim-treesitter',
        branch = 'main',
        lazy = false,
        build = ':TSUpdate',
        config = function()
            -- Requires the `tree-sitter` CLI to compile parsers.
            require("nvim-treesitter").install({
                "c", "lua", "vim", "rust", "python", "cpp", "bash",
                "make", "markdown", "json", "yaml", "toml", "diff",
            })

            -- Start highlighting and indentation for every filetype that has a parser.
            vim.api.nvim_create_autocmd("FileType", {
                callback = function(args)
                    if pcall(vim.treesitter.start, args.buf) then
                        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end,
    },
}
