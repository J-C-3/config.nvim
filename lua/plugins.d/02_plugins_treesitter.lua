plugins.treesitter = {
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
        dependencies = {
            "nvim-treesitter/nvim-treesitter-context",
            "HiPhish/rainbow-delimiters.nvim",
            "nvim-treesitter/nvim-treesitter-textobjects",
            "windwp/nvim-ts-autotag",
        },
        config = function()
            require('nvim-treesitter').install({
                "bash",
                "c",
                "c_sharp",
                "cmake",
                "devicetree",
                "dockerfile",
                "git_rebase",
                "gitattributes",
                "gitcommit",
                "gitignore",
                "go",
                "graphql",
                "html",
                "htmldjango",
                "http",
                "javascript",
                "json",
                "jsonnet",
                "jq",
                "llvm",
                "lua",
                "make",
                "markdown",
                "markdown_inline",
                "perl",
                "php",
                "phpdoc",
                "python",
                "racket",
                "ruby",
                "rust",
                "sql",
                "swift",
                "templ",
                "todotxt",
                "toml",
                "typescript",
                "vim",
                "yaml",
            })

            vim.api.nvim_create_autocmd('FileType', {
                callback = function() pcall(vim.treesitter.start) end,
            })

            require("nvim-ts-autotag").setup()

            require('nvim-treesitter-textobjects').setup({
                move = { set_jumps = true },
            })

            local select = require('nvim-treesitter-textobjects.select')
            for key, query in pairs({
                ["af"] = "@function.outer",
                ["if"] = "@function.inner",
                ["aC"] = "@class.outer",
                ["iC"] = "@class.inner",
                ["ac"] = "@conditional.outer",
                ["ic"] = "@conditional.inner",
                ["ae"] = "@block.outer",
                ["ie"] = "@block.inner",
                ["al"] = "@loop.outer",
                ["il"] = "@loop.inner",
                ["is"] = "@statement.inner",
                ["as"] = "@statement.outer",
                ["ad"] = "@comment.outer",
                ["am"] = "@call.outer",
                ["im"] = "@call.inner",
            }) do
                vim.keymap.set({ "x", "o" }, key, function()
                    select.select_textobject(query, "textobjects")
                end)
            end

            local move = require('nvim-treesitter-textobjects.move')
            vim.keymap.set({ "n", "x", "o" }, "]m",  function() move.goto_next_start("@function.outer",    "textobjects") end)
            vim.keymap.set({ "n", "x", "o" }, "]]",  function() move.goto_next_start("@class.outer",       "textobjects") end)
            vim.keymap.set({ "n", "x", "o" }, "]M",  function() move.goto_next_end("@function.outer",      "textobjects") end)
            vim.keymap.set({ "n", "x", "o" }, "][",  function() move.goto_next_end("@class.outer",         "textobjects") end)
            vim.keymap.set({ "n", "x", "o" }, "[m",  function() move.goto_previous_start("@function.outer","textobjects") end)
            vim.keymap.set({ "n", "x", "o" }, "[[",  function() move.goto_previous_start("@class.outer",   "textobjects") end)
            vim.keymap.set({ "n", "x", "o" }, "[M",  function() move.goto_previous_end("@function.outer",  "textobjects") end)
            vim.keymap.set({ "n", "x", "o" }, "[]",  function() move.goto_previous_end("@class.outer",     "textobjects") end)
        end
    },
}
