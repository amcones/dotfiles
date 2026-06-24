return{
    "lervag/vimtex",
    ft = { "tex", "latex" },
    config = function()
      vim.g.vimtex_view_method = 'zathura'
      vim.g.vimtex_compiler_method = 'latexmk'
      vim.g.vimtex_quickfix_mode = 0 
      vim.g.vimtex_syntax_conceal_disable = 1
      vim.opt.conceallevel = 1
      vim.g.tex_conceal='abdmg'

      vim.api.nvim_create_user_command("LatexSplitPreview", function()
        local tex = vim.fn.expand("%:p")
        local pdf = vim.fn.expand("%:p:r") .. ".pdf"
        vim.cmd("write")
        vim.cmd("VimtexCompile")
        vim.cmd("vsplit")
        vim.cmd("terminal zathura " .. vim.fn.shellescape(pdf))
      end, {})
    end,
}