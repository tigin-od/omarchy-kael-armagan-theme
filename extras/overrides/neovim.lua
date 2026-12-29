return {
  {
    "omacom/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        bg = "#050008",
        dark_bg = "#030005",
        darker_bg = "#000000",
        lighter_bg = "#160a1c",

        fg = "#eceaf5",
        dark_fg = "#b0a4c2",
        light_fg = "#f4f2fa",
        bright_fg = "#faf9ff",
        muted = "#8b7a9c",

        red = "#ff0033",
        yellow = "#fcee0a",
        orange = "#ff7a45",
        green = "#45e6a8",
        cyan = "#00f0ff",
        blue = "#9b7bff",
        magenta = "#b026ff",
        brown = "#a85b70",

        bright_red = "#ff4d70",
        bright_yellow = "#fff75c",
        bright_green = "#7dffc8",
        bright_cyan = "#70faff",
        bright_blue = "#bba6ff",
        bright_magenta = "#d17aff",

        accent = "#ff0033",
        cursor = "#00f0ff",
        foreground = "#eceaf5",
        background = "#050008",
        selection = "#6b0015",
        selection_foreground = "#f4f2fa",
        selection_background = "#6b0015",
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
  {
    "LazyVim/LazyVim",
    init = function()
      local function apply()
        if vim.g.colors_name ~= "aether" then return end
        local groups = {
          Normal = { fg = "#eceaf5", bg = "#050008" },
          NormalFloat = { fg = "#eceaf5", bg = "#0d0612" },
          FloatBorder = { fg = "#b026ff", bg = "#0d0612" },
          Visual = { fg = "#faf9ff", bg = "#6b0015" },
          CursorLine = { bg = "#0d0612" },
          LineNr = { fg = "#8b7a9c" },
          CursorLineNr = { fg = "#fcee0a", bold = true },
          WinSeparator = { fg = "#5a2580" },
          Pmenu = { fg = "#eceaf5", bg = "#0d0612" },
          PmenuSel = { fg = "#faf9ff", bg = "#6b0015", bold = true },
          Comment = { fg = "#8b7a9c", italic = true },
          Keyword = { fg = "#d17aff", bold = true },
          Function = { fg = "#00f0ff" },
          Search = { fg = "#faf9ff", bg = "#6b0015" },
          IncSearch = { fg = "#050008", bg = "#fcee0a" },
          StatusLine = { fg = "#eceaf5", bg = "#160a1c" },
          StatusLineNC = { fg = "#b0a4c2", bg = "#0d0612" },
        }
        for name, spec in pairs(groups) do vim.api.nvim_set_hl(0, name, spec) end
      end
      local group = vim.api.nvim_create_augroup("KaelArmaganTheme", { clear = true })
      vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = function() vim.schedule(apply) end })
      vim.api.nvim_create_autocmd("User", { group = group, pattern = "LazyVimStarted", callback = function() vim.schedule(apply) end })
      vim.api.nvim_create_autocmd("VimEnter", { group = group, callback = function() vim.schedule(apply) end })
    end,
  },
}
