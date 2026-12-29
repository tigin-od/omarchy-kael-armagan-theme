local active_border_color = { colors = { "#ff0033", "#b026ff" }, angle = 45 }
local inactive_border_color = "#5a2580"

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },
})
