vim.opt.number = true
vim.opt.cursorline = true
vim.opt.relativenumber = true
vim.opt.shiftwidth = 4
vim.opt.clipboard = "unnamedplus"
vim.opt.scrolloff = 4

vim.api.nvim_create_autocmd("FileType", {
    callback = function()
        pcall(vim.treesitter.start)
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    callback = function()
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99 

local function set_comment_color()
  local opts = { fg = "#2fa327", italic = true }
  vim.api.nvim_set_hl(0, "Comment", opts)
  vim.api.nvim_set_hl(0, "@comment", opts)
  vim.api.nvim_set_hl(0, "@comment.python", opts)
end

set_comment_color()

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = set_comment_color,
})
