-- lua/plugins/which-key.lua (最终简化版本)

return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
        -- 只需要调用 setup() 即可，它会自动工作
        require("which-key").setup({
            -- 你可以在这里进行一些自定义设置，但默认已经很好了
            -- 例如，让菜单在底部而不是顶部弹出
            -- layout = {
            --   align = "center",
            -- },
        })
    end,
}
