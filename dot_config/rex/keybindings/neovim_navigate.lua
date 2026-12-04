-- ctrl+h/j/k/l: move between panes, like vim-tmux-navigator.
-- If the focused pane runs (n)vim, pass the key through to it. The nvim config
-- (init.lua, navigate() keymaps) asks Rex to move focus once it has no
-- split left in that direction.
local terminal = "com.superlogical.terminal"
local editors = { nvim = true, vim = true, vi = true, view = true }

local function in_editor(ctx)
  local p = rex.block.call(terminal, "process", { block_id = ctx.block_id })
  local fg = p and p.foreground and p.foreground.name
  return fg ~= nil and editors[fg] == true
end

local function navigate(key, direction)
  rex.bind(key, function(ctx, ev)
    if in_editor(ctx) then
      return false -- let nvim have the key
    end
    rex.session.focus_direction({ direction = direction, wrap = false })
    return true
  end)
end

navigate("ctrl+h", "left")
navigate("ctrl+j", "down")
navigate("ctrl+k", "up")
navigate("ctrl+l", "right")
