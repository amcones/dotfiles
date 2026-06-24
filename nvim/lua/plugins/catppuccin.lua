return {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000, -- 确保在所有插件前加载
    lazy = false,    -- 启动时立即加载主题
    config = function()
      require("catppuccin").setup({
        flavour = "frappe", -- latte, frappe, macchiato, mocha
        transparent_background = false,
        no_italic = true,
        no_bold = true,
        no_underline = true,
      })
      vim.cmd.colorscheme("catppuccin-frappe")
    end,
}