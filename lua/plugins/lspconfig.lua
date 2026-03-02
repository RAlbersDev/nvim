return {
  'neovim/nvim-lspconfig',
  lazy = false,
  config = function()
	  vim.keymap.set('n', '<leader>hd', vim.lsp.buf.hover, { desc = 'Show hover information' })
	  vim.keymap.set('n', '<leader>gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
      vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = 'Show code actions' })
  end
}
