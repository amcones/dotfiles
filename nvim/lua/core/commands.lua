vim.api.nvim_create_user_command("MarkdownPreview", function()
  vim.cmd("w")
  vim.cmd("terminal glow " .. vim.fn.shellescape(vim.fn.expand("%")))
end, {})