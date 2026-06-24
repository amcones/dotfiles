local map = vim.keymap.set
local opts = { noremap = true, silent = true }

map({ "n", "v" }, "<leader>y", '"+y', { desc = "复制到系统剪贴板" })
map("n", "<leader>p", '"+p', { desc = "从系统剪贴板粘贴" })

map("n", "<leader>nh", ":nohlsearch<CR>", { desc = "取消搜索高亮" })

map("n", "<leader>sv", "<C-w>v", { desc = "垂直分屏" })
map("n", "<leader>sh", "<C-w>s", { desc = "水平分屏" })
map("n", "<leader>se", "<C-w>=", { desc = "平均分屏" })
map("n", "<leader>sx", ":close<CR>", { desc = "关闭当前分屏" })

map("n", "<S-l>", ":bnext<CR>", { desc = "下一个缓冲区" })
map("n", "<S-h>", ":bprevious<CR>", { desc = "上一个缓冲区" })
map("n", "<leader>bd", ":bdelete<CR>", { desc = "关闭当前缓冲区" })

map("n", "<leader>w", ":w<CR>", { desc = "保存文件" })
map("n", "<leader>q", ":q<CR>", { desc = "退出文件" })

map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "查找文件" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "内容搜索" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "查找缓冲区" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "查找帮助文档" })

map("n", "gd", vim.lsp.buf.definition, { desc = "跳转定义" })
map("n", "gr", vim.lsp.buf.references, { desc = "查找引用" })
map("n", "K", vim.lsp.buf.hover, { desc = "悬停文档" })
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "重命名符号" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "代码操作" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "上一个诊断" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "下一个诊断" })
map("n", "<leader>dl", "<cmd>Telescope diagnostics<cr>", { desc = "显示诊断列表" })

map("n", "<leader>f", function()
  if pcall(require, "conform") then
    require("conform").format({ async = true, lsp_fallback = true })
  else
    vim.lsp.buf.format({ async = true })
  end
end, { desc = "格式化代码" })

map("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "文件树切换" })

map("n", "<leader>tt", "<cmd>ToggleTerm<cr>", { desc = "打开终端" })

map("n", "<leader>gg", "<cmd>LazyGit<cr>", { desc = "打开 LazyGit" })

map({ "n", "i" }, "<C-a>", "<Home>", { desc = "跳转行首" })
map({ "n", "i" }, "<C-e>", "<End>", { desc = "跳转行尾" })

map({"n"},"<leader>lp",":LatexSplitPreview<CR>",{desc="latex 预览"})