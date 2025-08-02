-- lua/plugins/hop.lua (编辑增强：快速跳转)

return {
    "phaazon/hop.nvim",
    branch = "v2",         -- 使用 v2 分支，这是最新的稳定版本
    event = "BufReadPost", -- 在读取文件后加载
    config = function()
        require("hop").setup({
            -- 默认配置已经很好，这里可以添加自定义设置
            -- 例如，自定义提示符或颜色
            -- hints = {
            --   -- hint_offset = -1,
            --   -- hint_position = "top",
            -- },
            -- keys = "etovxqpdygfblzhckisuran", -- 自定义跳转字符
        })

        -- 设置快捷键
        local hop = require("hop")
        local directions = require("hop.hint").HintDirection

        -- 单字符跳转 (覆盖 Vim 默认的 f/F/t/T，使其支持 Hop 提示)
        vim.keymap.set("n", "f",
            function() hop.hint_char1({ direction = directions.AFTER_CURSOR, current_line_only = true }) end,
            { desc = "Hop: 当前行向前查找字符" })
        vim.keymap.set("n", "F",
            function() hop.hint_char1({ direction = directions.BEFORE_CURSOR, current_line_only = true }) end,
            { desc = "Hop: 当前行向后查找字符" })
        vim.keymap.set("n", "t",
            function() hop.hint_char1({ direction = directions.AFTER_CURSOR, current_line_only = true, hint_offset = -1 }) end,
            { desc = "Hop: 当前行向前查找字符（到前一个）" })
        vim.keymap.set("n", "T",
            function() hop.hint_char1({ direction = directions.BEFORE_CURSOR, current_line_only = true, hint_offset = 1 }) end,
            { desc = "Hop: 当前行向后查找字符（到后一个）" })

        -- 两字符跳转 (非常强大，通常映射到 s/S)
        vim.keymap.set("n", "s", function() hop.hint_char2() end, { desc = "Hop: 全局两字符跳转" })
        vim.keymap.set("n", "S", function() hop.hint_char2({ current_line_only = true }) end, { desc = "Hop: 当前行两字符跳转" })

        -- 全局跳转 (通过 <leader>h 菜单)
        vim.keymap.set("n", "<leader>hw", function() hop.hint_words({ current_line_only = false }) end,
            { desc = "Hop: 全局单词跳转" })
        vim.keymap.set("n", "<leader>hl", function() hop.hint_lines() end, { desc = "Hop: 行跳转" })
        vim.keymap.set("n", "<leader>hp", function() hop.hint_patterns() end, { desc = "Hop: 模式跳转" })
        -- vim.keymap.set("n", "<leader>hL", function() hop.hint_long_words() end, { desc = "Hop: 长单词跳转" }) -- 移除或注释掉此行，因为 'hint_long_words' 不存在

        -- 视觉模式下的跳转 (用于快速选择)
        vim.keymap.set("v", "s", function() hop.hint_char2() end, { desc = "Hop: 视觉模式两字符跳转" })
        vim.keymap.set("v", "S", function() hop.hint_char2({ current_line_only = true }) end,
            { desc = "Hop: 视觉模式当前行两字符跳转" })
        vim.keymap.set("v", "f",
            function() hop.hint_char1({ direction = directions.AFTER_CURSOR, current_line_only = true }) end,
            { desc = "Hop: 视觉模式当前行向前查找字符" })
        vim.keymap.set("v", "F",
            function() hop.hint_char1({ direction = directions.BEFORE_CURSOR, current_line_only = true }) end,
            { desc = "Hop: 视觉模式当前行向后查找字符" })
    end,
}
