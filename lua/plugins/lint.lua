return {
    'mfussenegger/nvim-lint',
    event = {
        'BufReadPre',
        'BufNewFile',
    },
    config = function()
        local lint = require('lint')
        lint.linters_by_ft = {
            lua = { 'stylua' }
        }

        vim.keymap.set('n', '<leader>lf', function()
            lint.try_lint()
        end, { desc = 'Trigger linting for current file' })
    end,
}
