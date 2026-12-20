-- CapsLock is Compose on the desktop, which eats the next key in games (CS binds CapsLock).
-- While a "game"-tagged window has focus, CapsLock sends no keysym; games still see the scancode.
local desktop_kb_options = nil

local function caps_follow_focus(window)
  local in_game = window ~= nil and o.has_tag(window, "game")

  if in_game and desktop_kb_options == nil then
    desktop_kb_options = hl.get_config("input.kb_options") or ""
    hl.config({ input = { kb_options = "caps:none" } })
  elseif not in_game and desktop_kb_options ~= nil then
    hl.config({ input = { kb_options = desktop_kb_options } })
    desktop_kb_options = nil
  end
end

hl.on("window.active", caps_follow_focus)

hl.on("config.reloaded", function()
  desktop_kb_options = nil
  caps_follow_focus(hl.get_active_window())
end)
