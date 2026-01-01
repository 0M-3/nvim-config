return {
  "mbbill/undotree",
  config = function()
    -- Use FC on Windows. This runs after the plugin is loaded.
    if vim.fn.has("win32") == 1 then
      vim.g.undotree_DiffCommand = "FC"
    end
    -- You can also set keymaps here
    vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle, { desc = "Undotree" })
  end,
}
