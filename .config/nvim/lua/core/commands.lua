local function set_indent(n)
  vim.opt.tabstop = n
  vim.opt.shiftwidth = n
end

vim.api.nvim_create_user_command("Indent", function(opts)
  set_indent(tonumber(opts.args))
end, { nargs = 1 })
