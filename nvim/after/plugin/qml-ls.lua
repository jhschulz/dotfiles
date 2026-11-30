-- vim.lsp.config('qmlls', { cmd = { 'qmlls6 -E ' .. vim.fn.getcwd() } })
vim.lsp.config('qmlls', { cmd = { 'qmlls6' } })
vim.lsp.enable('qmlls')
