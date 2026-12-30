vim.lsp.enable{'clangd'}

-- Diagnostic
vim.diagnostic.config({
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = '●',
            [vim.diagnostic.severity.WARN]  = '●',
            [vim.diagnostic.severity.INFO]  = '●',
            [vim.diagnostic.severity.HINT]  = '●',
        },
    },
    jump = {
        on_jump = function(_, bufnr) -- [d / ]d
            vim.diagnostic.open_float(bufnr, {
                scope = 'cursor',
                focus = false,
                border = 'rounded',
            })
        end,
    },
})

vim.keymap.set('n', '<leader>d', function()
    vim.diagnostic.open_float(0, {
        scope = 'cursor',
        focus = false,
    })
end, { desc = 'Show diagnostic' })
-- Autocomplete

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))

    -- Enable auto-completion.
    if client:supports_method('textDocument/completion') then
      local chars = {}
      for i = 32, 126 do
        table.insert(chars, string.char(i))
      end
      client.server_capabilities.completionProvider.triggerCharacters = chars

      vim.lsp.completion.enable(true, client.id, ev.buf, {
        autotrigger = true
      })
    end

    -- Format on save
    if client:supports_method('textDocument/formatting') then
      vim.api.nvim_create_autocmd('BufWritePre', {
        buffer = ev.buf,
        callback = function()
          vim.lsp.buf.format({ bufnr = ev.buf, id = client.id, timeout_ms = 1000 })
        end,
      })
    end
  end,
})


-- Quickfix

vim.keymap.set("n","<leader>dq", function() 
  vim.diagnostic.setqflist() 
end, {desc = "Send diagnostic to Quickfix"})
