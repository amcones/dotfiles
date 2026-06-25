return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",                     -- 安装后自动更新 parser
  event = { "BufReadPost", "BufNewFile" }, -- 延迟加载，提升启动速度
  config = function()
    require("nvim-treesitter.config").setup({
      ensure_installed = {
        "lua", "vim", "bash", "markdown", "markdown_inline", "json", "yaml", "python", "cpp", "c", "javascript",
        "typescript"
      },               -- 可根据需要增删语言
      highlight = {
        enable = true, -- 启用语法高亮
        disable = { "tex", "latex" },
        additional_vim_regex_highlighting = false,
      },
      indent = {
        enable = true,
      },
    })
  end,
}
