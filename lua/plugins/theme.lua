-- lua/plugins/theme.lua

return {
  -- 第一个插件：tokyonight 主题
  "folke/tokyonight.nvim",
  
  -- lazy = false 表示 Neovim 启动时立即加载这个插件
  -- 对于主题插件，我们通常希望它能立即生效
  lazy = false, 
  
  -- priority = 1000 确保这个插件优先加载
  -- 这很重要，可以防止界面闪烁
  priority = 1000, 
  
  -- config 函数会在插件加载后执行
  config = function()
    -- 设置颜色主题为 tokyonight
    vim.cmd.colorscheme "tokyonight"
  end,
}
