-- lua/plugins/autopairs.lua (编辑增强：自动配对)

return {
    "windwp/nvim-autopairs",
    event = "InsertEnter", -- 进入插入模式时加载
    config = function()
        require("nvim-autopairs").setup({
            -- 默认配置已经很好，这里可以添加自定义规则
            -- 例如，禁用特定文件类型
            -- disable_filetype = { "TelescopePrompt", "vim" },
            -- map_bs = true, -- 启用退格键删除配对
            -- map_c_h = true, -- 启用 Ctrl+h 删除配对
        })
        -- 如果你想在插入模式下，按回车键时自动缩进
        -- local cmp_autopairs = require("nvim-autopairs.completion.cmp")
        -- local cmp = require("cmp")
        -- cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
}
