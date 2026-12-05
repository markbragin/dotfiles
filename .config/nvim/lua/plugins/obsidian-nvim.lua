return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",  -- recommended, use latest release instead of latest commit
  lazy = true,
  ft = "markdown",
  opts = {
    workspaces = {
      {
        name = "knowledge",
        path = "~/notes",
      },
      {
        name = "personal",
        path = "~/pnotes",
      },
    },
    legacy_commands = false,
    ui = {
      enable = false,
    },
    checkbox = {
      enabled = true,
      order = { " ", "x", ">", "~", "!" },
    },
    daily_notes = {
      -- Optional, if you keep daily notes in a separate directory.
      folder = "daily",
    },
    attachments = {
      folder = "attachments",  -- This is the default
    },
  },
}
