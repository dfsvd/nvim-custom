-- lua/plugins/nvim-tree.lua
return {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- 依赖图标插件
    config = function()
        local nvimtree = require("nvim-tree")

        -- 在 nvim-tree 加载时，禁用 netrw (Neovim 的默认文件浏览器)
        vim.g.loaded_netrw = 1
        vim.g.loaded_netrwPlugin = 1

        nvimtree.setup({
            -- 默认情况下不显示 git 状态图标，可以开启
            git = {
                enable = true,
            },
            -- 在文件树中渲染图标
            renderer = {
                icons = {
                    show = {
                        file = true,
                        folder = true,
                        folder_arrow = true,
                        git = true,
                    },
                },
            },
            -- 当没有其他文件打开时，自动打开 nvim-tree
            actions = {
                open_file = {
                    quit_on_open = true,
                },
            },
        })
    end,
}
