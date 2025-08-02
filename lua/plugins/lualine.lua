-- lua/plugins/lualine.lua

return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- 依赖图标插件

    config = function()
        require("lualine").setup({
            options = {
                -- 主题，设为 tokyonight 与你的编辑器主题保持一致
                theme = "tokyonight",

                -- 分隔符样式，这些漂亮的箭头就是在这里设置的
                component_separators = { left = '', right = '' },
                section_separators = { left = '', right = '' },

                disabled_filetypes = {
                    statusline = {},
                    winbar = {},
                },
                ignore_focus = {},
                always_divide_middle = true,
                globalstatus = false,
                refresh = {
                    statusline = 1000,
                    tabline = 1000,
                    winbar = 1000,
                }
            },

            -- =======================================================
            -- 重点在这里：我们来配置状态栏显示的内容
            -- =======================================================
            sections = {
                -- 左侧
                lualine_a = { 'mode' },
                lualine_b = { 'branch', 'diff', 'diagnostics' },
                lualine_c = { { 'filename', path = 1 } }, -- path=1 表示只显示文件名，而不是完整路径

                -- 中间
                lualine_y = { 'progress' },
                lualine_z = { 'location' },

                -- 右侧 (核心修改区域)
                -- 我们把编码、文件格式、文件类型都放在这里
                lualine_x = {
                    'encoding',   -- -> 显示 'utf-8'
                    'fileformat', -- -> 显示 Windows/Linux 图标
                    'filetype'    -- -> 显示 'markdown', 'lua' 等
                },
            },
            inactive_sections = {
                lualine_c = { { 'filename', path = 1 } },
                lualine_x = { 'location' },
            },
            tabline = {},
            winbar = {},
            inactive_winbar = {},
            extensions = {}
        })
    end,
}
