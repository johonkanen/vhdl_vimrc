return {
    "nvim-telescope/telescope.nvim",

    tag = "v0.2.2",

    dependencies = {
        "nvim-lua/plenary.nvim",
        -- Render vim.ui.select (used by the Claude session picker) as a Telescope window.
        "nvim-telescope/telescope-ui-select.nvim",
    },

    config = function()
        require('telescope').setup({
          defaults = {
            -- Lua patterns, matched against the path
            file_ignore_patterns = {
              "^%.git/", "/%.git/",
              "^node_modules/", "/node_modules/",
              "^target/", "/target/",
            },
            -- rg respects .gitignore by itself inside git repos
            vimgrep_arguments = {
              'rg',
              '--color=never',
              '--no-heading',
              '--with-filename',
              '--line-number',
              '--column',
              '--smart-case',
              '--glob=!**/.git/*',    -- Ignore .git directory
              '--hidden',             -- Include hidden files
            },
          },
          extensions = {
            ["ui-select"] = {
              require("telescope.themes").get_dropdown({}),
            },
          },
        })

        require('telescope').load_extension('ui-select')

        local builtin = require('telescope.builtin')
        vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
        vim.keymap.set('n', '<C-p>', builtin.git_files, {})
        vim.keymap.set('n', '<leader>pws', function()
            local word = vim.fn.expand("<cword>")
            builtin.grep_string({ search = word })
        end)
        vim.keymap.set('n', '<leader>pWs', function()
            local word = vim.fn.expand("<cWORD>")
            builtin.grep_string({ search = word })
        end)
        vim.keymap.set('n', '<leader>ps', function()
            builtin.grep_string({ search = vim.fn.input("Grep > ") })
        end)
        vim.keymap.set('n', '<leader>vh', builtin.help_tags, {})
    end
}
