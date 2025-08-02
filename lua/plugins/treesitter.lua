-- lua/plugins/treesitter.lua (视觉辅助：彩色括号)

return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",                           -- 首次安装后运行此命令下载解析器
    event = "BufReadPost",                         -- 在读取文件后加载
    dependencies = {
        "nvim-treesitter/nvim-treesitter-textobjects", -- 文本对象增强
    },
    config = function()
        require("nvim-treesitter.configs").setup({
            -- 确保安装了常用语言的解析器
            ensure_installed = {
                "c", "cpp", "lua", "vim", "vimdoc", "query", "javascript", "typescript",
                "html", "css", "json", "markdown", "markdown_inline", "python", "rust",
            },
            -- 启用语法高亮
            highlight = {
                enable = true,
                -- disable = { "lua" }, -- 如果你不想在特定文件类型中启用高亮，可以在这里禁用
                additional_vim_regex_highlighting = false,
            },
            -- 启用增量选择 (可选，用于更精细的文本选择)
            incremental_selection = {
                enable = true,
                keymaps = {
                    init_selection = "<C-space>",
                    node_incremental = "<C-space>",
                    scope_incremental = "<C-s>",
                    node_decremental = "<bs>",
                },
            },
            -- 启用缩进
            indent = { enable = true },
            -- 启用彩色括号 (Rainbow Brackets)
            rainbow = {
                enable = true,
                -- disable = { "jsx", "cpp" }, -- 如果在某些语言中表现不佳，可以禁用
                extended_mode = true, -- 启用扩展模式，支持更多括号类型
                max_file_lines = nil, -- 最大文件行数，超过此行数禁用，nil表示不限制
                -- colors = {}, -- 自定义颜色，默认为主题颜色
                termcolors = true, -- 启用终端颜色
            },
            -- 文本对象 (Text Objects)
            textobjects = {
                select = {
                    enable = true,
                    lookahead = true, -- 查找下一个文本对象
                    keymaps = {
                        -- 括号/引号内的文本对象
                        ["af"] = "@function.outer",
                        ["if"] = "@function.inner",
                        ["ac"] = "@class.outer",
                        ["ic"] = "@class.inner",
                        ["aa"] = "@parameter.outer",
                        ["ia"] = "@parameter.inner",
                        ["a("] = "@container.outer",
                        ["i("] = "@container.inner",
                        ["a["] = "@container.outer",
                        ["i["] = "@container.inner",
                        ["a{"] = "@container.outer",
                        ["i{"] = "@container.inner",
                        ["a<"] = "@container.outer",
                        ["i<"] = "@container.inner",
                    },
                },
                swap = {
                    enable = true,
                    swap_next = {
                        ["<leader>a"] = "@parameter.inner",
                    },
                    swap_previous = {
                        ["<leader>A"] = "@parameter.inner",
                    },
                },
                move = {
                    enable = true,
                    set_jumps = true, -- 移动时设置跳转点
                    goto_next_start = {
                        ["]m"] = "@function.outer",
                        ["]]"] = "@class.outer",
                    },
                    goto_next_end = {
                        ["]M"] = "@function.outer",
                        ["]["] = "@class.outer",
                    },
                    goto_previous_start = {
                        ["[m"] = "@function.outer",
                        ["[["] = "@class.outer",
                    },
                    goto_previous_end = {
                        ["[M"] = "@function.outer",
                        ["[]"] = "@class.outer",
                    },
                },
            },
        })
    end,
}
