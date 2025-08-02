-- lua/plugins/telescope.lua

return {
    "nvim-telescope/telescope.nvim",            -- 1. 指定要安装的插件是 'nvim-telescope/telescope.nvim'。
    tag = "0.1.5",                              -- 2. 指定插件的版本为 '0.1.5'。这有助于确保插件的稳定性，避免因最新版本引入的潜在问题。
    dependencies = { "nvim-lua/plenary.nvim" }, -- 3. 声明此插件的依赖项。'plenary.nvim' 是 Telescope 正常运行所必需的通用 Lua 函数库。

    config = function()
        -- 检查 plenary.nvim 是否加载，Telescope 依赖它
        local plenary_ok, plenary = pcall(require, "plenary")
        if not plenary_ok then
            vim.notify("错误：plenary.nvim 未加载，Telescope 可能无法正常工作。", vim.log.levels.ERROR)
            return
        end

        -- 设置 Telescope
        require("telescope").setup({
            defaults = { -- 6. 'defaults' 表用于设置所有 Telescope 选择器（picker）的默认行为。
                -- 常用配置
                file_ignore_patterns = { "%.git/", "node_modules/", "%.DS_Store", "%.vscode/" },
                hidden = false,
                dynamic_preview_title = true,

                -- !!! 关键修正：确保 horizontal 布局的配置正确嵌套 !!!
                -- layout_config 内部应该直接是布局策略的名称（如 horizontal, vertical 等）
                layout_config = {
                    horizontal = {           -- 这是针对 'horizontal' 布局策略的配置
                        prompt_position = "top",
                        preview_width = 0.5, -- 预览窗口宽度占总宽度的50%
                        results_width = 0.5, -- 结果列表宽度占总宽度的50%
                        -- 也可以设置整个水平布局的宽度和高度，确保有足够空间
                        width = 0.8,         -- 整个 Telescope 窗口宽度占屏幕的80%
                        height = 0.9,        -- 整个 Telescope 窗口高度占屏幕的90%
                    },
                    -- !!! 重要：这里不应该有任何直接的 width, height, prompt_position, preview_width, results_width 等键 !!!
                    -- 它们必须嵌套在具体的布局策略（如 horizontal）内部。
                    -- 如果你还想配置其他布局策略（如 vertical, center 等），可以在这里添加
                    -- vertical = {
                    --   prompt_position = "top",
                    --   preview_height = 0.5,
                    -- },
                },

                mappings = {
                    i = {
                        ["<C-j>"] = "move_selection_next",
                        ["<C-k>"] = "move_selection_previous",
                        ["<C-c>"] = "close",
                        ["<C-u>"] = "preview_scrolling_up",
                        ["<C-d>"] = "preview_scrolling_down",
                    },
                    n = {
                        ["j"] = "move_selection_next",
                        ["k"] = "move_selection_previous",
                        ["q"] = "close",
                    },
                },
                sorting_strategy = "ascending",
                layout_strategy = "horizontal",
                initial_mode = "insert",
                prompt_prefix = "🔍 ",
                selection_caret = "❯ ",
                entry_prefix = "  ",
            },
        })

        -- 启用 Telescope 的内置快捷键（可选，因为你的 keymaps.lua 已经定义了）
        -- local builtin = require("telescope.builtin")
        -- vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = "查找文件" })
        -- vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = "全局搜索" })
        -- vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = "查找已打开文件" })
        -- vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = "查找帮助" })
        -- 7. 这部分代码被注释掉了。它展示了如何直接在 Telescope 的配置中设置快捷键。
        --    由于你已经在 `lua/core/keymaps.lua` 中定义了这些快捷键，并且在其中加入了对 Telescope 是否安装的判断，
        --    所以这里不需要重复设置，避免冲突。
    end,
}
