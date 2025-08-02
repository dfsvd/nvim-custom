-- lua/core/options.lua

-- 使用 vim.opt 来设置选项，这是推荐的方式
local opt = vim.opt

-- [[ 编辑器行为 ]]
-- -----------------------------------------------------

-- 行号
opt.number = true          -- 显示行号
opt.relativenumber = true  -- 显示相对行号，方便跳转

-- 缩进
opt.tabstop = 4            --  Tab 键的宽度为 4 个空格
opt.shiftwidth = 4         --  自动缩进的宽度为 4 个空格
opt.expandtab = true       -- 按下 Tab 键时插入空格，而不是制表符
opt.autoindent = true      -- 自动缩进

-- 换行
opt.wrap = false           -- 关闭自动换行
opt.breakindent = true     -- 换行时保持缩进

-- 分屏行为 (Splitting Behavior)
opt.splitbelow = true      -- 水平分屏时，新窗口出现在下方
opt.splitright = true      -- 垂直分屏时，新窗口出现在右方

-- 搜索
opt.ignorecase = true      -- 搜索时忽略大小写
opt.smartcase = true       -- 如果搜索词中包含大写字母，则不忽略大小写

-- [[ UI 外观 ]]
-- -----------------------------------------------------

-- 界面
opt.termguicolors = true   -- 启用真彩色，对于主题显示很重要！
opt.signcolumn = "yes"     -- 始终显示符号列，防止屏幕抖动
opt.scrolloff = 8          -- 光标上下保留 8 行的上下文

-- [[ 功能性 ]]
-- -----------------------------------------------------

opt.mouse = "a"            -- 在所有模式下启用鼠标
opt.clipboard = "unnamedplus" -- 与系统剪贴板共享内容
opt.undofile = true        -- 启用撤销历史文件，关闭再打开也能撤销
opt.autoread = true        -- 当文件在外部被修改时，自动重新加载

-- 其他
opt.updatetime = 250       -- 降低更新时间，用于各种插件的即时反馈
opt.cursorline = true      -- 高亮当前行
