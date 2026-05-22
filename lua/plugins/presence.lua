return {
  "andweeb/presence.nvim",
  event = "VimEnter",
  cmd = { "PresenceStart", "PresenceStop", "PresenceToggle" },
  config = function()
    require("presence").setup({
      auto_update = true,
      neovim_image_text = "Locked in with Neovim",
      main_image = "file",
      enable_line_number = false,
      debounce_time = 5000,
      show_time = true,
      editing_text = "Coding %s",
      file_explorer_text = "Browsing %s",
      git_commit_text = "Committing changes",
      plugin_manager_text = "Tuning Neovim",
      reading_text = "Reading %s",
      workspace_text = "In %s",
      line_number_text = "Line %s out of %s",
      buttons = false,
    })
  end
}
