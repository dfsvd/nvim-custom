-- lua/plugins/surround.lua (编辑增强：环绕操作)

return {
    "kylechui/nvim-surround",
    tag = "*",        -- 使用最新稳定版本
    event = "VeryLazy", -- 懒加载
    config = function()
        require("nvim-surround").setup({
            -- 默认配置已经很好，无需额外设置
            -- 例如，你可以自定义映射，但通常不需要
            -- mappings = {
            --   basic = false, -- 禁用默认基本映射
            --   -- add = "ys",
            --   -- delete = "ds",
            --   -- change = "cs",
            -- },
        })
    end,
}
