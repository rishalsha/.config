-- Options are automatically loaded on VeryLazy
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.cmd("MarkdownPreview")
  end,
})

vim.api.nvim_create_user_command("GlowPreview", function()
  local filename = vim.api.nvim_buf_get_name(0)
  local term_buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_option(term_buf, "buftype", "terminal")
  vim.cmd("vsplit")
  vim.cmd("buffer " .. term_buf)
  vim.fn.termopen("glow " .. filename)
end, {})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.keymap.set("n", "<leader>cp", ":GlowPreview<cr>", { buffer = true })
  end,
})
