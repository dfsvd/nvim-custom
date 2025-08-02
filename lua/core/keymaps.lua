-- lua/core/keymaps.lua (最终正确版本)

-- 1. 设置 Leader 键为空格
-- 这是最最重要的一行！
vim.g.mapleader = " "
vim.g.localleader = " "

-- 2. 获取 Neovim 内置的快捷键设置函数
local keymap_set = vim.keymap.set

-- 3. 定义一些不依赖任何插件的、实用的快捷键

-- 在普通模式下 (Normal Mode)
-- 'n' 代表普通模式
-- { noremap = true, silent = true } 是推荐的默认选项，
-- noremap=true: 防止快捷键递归触发，非常重要
-- silent=true: 执行命令时不在命令行区域回显，保持界面干净

-- 示例：使用 <leader>e 快速打开文件树（这个快捷键与 NvimTree 插件相关）
-- 我们把它放在这里，因为它是非常核心和常用的操作
-- keymap_set('n', '<leader>e', '<cmd>NvimTreeToggle<cr>', { noremap = true, silent = true, desc = "打开/关闭文件树" })

-- 使用 Ctrl+b 快速打开/关闭文件树（类似 VSCode）
keymap_set('n', '<C-b>', '<cmd>NvimTreeToggle<cr>', { noremap = true, silent = true, desc = "打开/关闭文件树" })

-- 示例：窗口操作快捷键
keymap_set('n', '<leader>wh', '<C-w>h', { noremap = true, silent = true, desc = "切换到左边窗口" })
keymap_set('n', '<leader>wj', '<C-w>j', { noremap = true, silent = true, desc = "切换到下边窗口" })
keymap_set('n', '<leader>wk', '<C-w>k', { noremap = true, silent = true, desc = "切换到上边窗口" })
keymap_set('n', '<leader>wl', '<C-w>l', { noremap = true, silent = true, desc = "切换到右边窗口" })
keymap_set('n', '<leader>wc', '<cmd>close<cr>', { noremap = true, silent = true, desc = "关闭当前窗口" })
keymap_set('n', '<leader>ws', '<cmd>split<cr>', { noremap = true, silent = true, desc = "水平分屏" })
keymap_set('n', '<leader>wv', '<cmd>vsplit<cr>', { noremap = true, silent = true, desc = "垂直分屏" })

-- 说明：窗口操作主菜单
vim.keymap.set('n', '<leader>w', '<Nop>', { desc = "窗口" })

-- 说明：缓冲区操作主菜单
vim.keymap.set('n', '<leader>b', '<Nop>', { desc = "缓冲区" })

-- 说明：文件操作主菜单（VSCode风格）
vim.keymap.set('n', '<leader>f', '<Nop>', { desc = "文件" })

-- 说明：Hop 快速跳转主菜单
vim.keymap.set('n', '<leader>h', '<Nop>', { desc = "Hop 跳转" })

-- 文件操作（全部合并到 <leader>f 前缀，参考 VSCode 文件菜单）
keymap_set('n', '<leader>fs', '<cmd>w<cr>', { noremap = true, silent = true, desc = "保存文件" })
keymap_set('n', '<leader>fS', '<cmd>wa<cr>', { noremap = true, silent = true, desc = "全部保存" })
keymap_set('n', '<leader>fn', '<cmd>enew<cr>', { noremap = true, silent = true, desc = "新建文件" })

-- 打开文件（需要安装 Telescope，否则会报错）
keymap_set('n', '<leader>fo', function()
    local ok = pcall(require, "telescope.builtin")
    if ok then
        require("telescope.builtin").find_files()
    else
        vim.notify("Telescope 未安装", vim.log.levels.ERROR)
    end
end, { noremap = true, silent = true, desc = "打开文件" })

keymap_set('n', '<leader>fc', '<cmd>bd<cr>', { noremap = true, silent = true, desc = "关闭当前文件" })

-- 关闭所有文件（加确认）
keymap_set('n', '<leader>fC', function()
    if vim.fn.confirm("关闭所有文件？", "&Yes\n&No") == 1 then
        vim.cmd("bufdo bd")
    end
end, { noremap = true, silent = true, desc = "关闭所有文件" })

-- 重命名文件（只是另存为，原文件不会删除）
keymap_set('n', '<leader>fr', function()
    vim.ui.input({ prompt = "重命名为: " }, function(input)
        if input and input ~= "" then
            vim.cmd("saveas " .. input)
            vim.notify("请手动删除原文件以完成重命名", vim.log.levels.WARN)
        end
    end)
end, { noremap = true, silent = true, desc = "重命名文件" })

-- 查找文件（需要安装 Telescope）
keymap_set('n', '<leader>ff', function()
    local ok = pcall(require, "telescope.builtin")
    if ok then
        require("telescope.builtin").find_files()
    else
        vim.notify("Telescope 未安装", vim.log.levels.ERROR)
    end
end, { noremap = true, silent = true, desc = "查找文件" })

-- 查找已打开文件（需要安装 Telescope）
keymap_set('n', '<leader>fb', function()
    local ok = pcall(require, "telescope.builtin")
    if ok then
        require("telescope.builtin").buffers()
    else
        vim.notify("Telescope 未安装", vim.log.levels.ERROR)
    end
end, { noremap = true, silent = true, desc = "查找已打开文件" })

-- 删除当前文件（加确认，且关闭buffer）
keymap_set('n', '<leader>fd', function()
    local filename = vim.fn.expand("%")
    if filename == "" then
        vim.notify("没有可删除的文件", vim.log.levels.WARN)
        return
    end
    if vim.fn.confirm("确定要删除当前文件？", "&Yes\n&No") == 1 then
        vim.fn.delete(filename)
        vim.cmd("bdelete")
        vim.notify("文件已删除: " .. filename)
    end
end, { noremap = true, silent = true, desc = "删除当前文件" })

keymap_set('n', '<leader>fq', '<cmd>q!<cr>', { noremap = true, silent = true, desc = "强制关闭当前文件" })
keymap_set('n', '<leader>fQ', '<cmd>qa!<cr>', { noremap = true, silent = true, desc = "强制关闭所有文件" })
keymap_set('n', '<leader>fw', '<cmd>wq<cr>', { noremap = true, silent = true, desc = "保存并关闭当前文件" })

-- 你也可以添加其他模式的快捷键，例如在插入模式 (Insert Mode) 'i'
-- keymap_set('i', '<C-h>', '<Left>', { noremap = true, silent = true })

print("✅ Core keymaps loaded successfully!") -- 这是一个小技巧，启动时看到这行就说明文件被正确加载了
