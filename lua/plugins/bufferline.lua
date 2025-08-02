-- lua/plugins/bufferline.lua

return {
  "akinsho/bufferline.nvim",
  -- `event = "VimEnter"` 原来在这里，但因为下面我们用了 lazy=false, 所以可以去掉
  -- lazy.nvim 会自动处理依赖
  dependencies = { "nvim-tree/nvim-web-devicons" },

  -- 你提供的快捷键配置，非常棒！
  keys = {
    -- 按 <leader>b 触发，像一个菜单，b for buffer
    { "<leader>bh", "<cmd>BufferLineCyclePrev<cr>", desc = "上一个 Buffer" },
    { "<leader>bl", "<cmd>BufferLineCycleNext<cr>", desc = "下一个 Buffer" },
    { "<leader>bd", "<cmd>bdelete<cr>", desc = "关闭当前 Buffer" },
    { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "关闭其他 Buffer" },
    { "<leader>bp", "<cmd>BufferLinePick<cr>", desc = "选择 Buffer (Pick)" },
    { "<leader>bc", "<cmd>BufferLinePickClose<cr>", desc = "选择并关闭 Buffer" },
  },

  -- lazy = false 确保 bufferline 在启动时总是可见的
  -- 对于UI组件，这通常是期望的行为
  lazy = false,

  -- opts 表用于传递插件的设置
  opts = {
    options = {
      mode = "buffers",
      separator_style = "slant",
      show_buffer_close_icons = true,
      show_close_icon = "user",
    },
  },
}
