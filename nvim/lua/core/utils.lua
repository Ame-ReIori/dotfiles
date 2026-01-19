function Augroup(name)
  return vim.api.nvim_create_augroup("amenvim_" .. name, { clear = true })
end


