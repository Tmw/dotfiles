-- Keys bound to a Rex action, incl. the tmux-style ctrl+a prefix.

local PREFIX = "ctrl+a"
-- tmux-style prefix binding: tmux_prefix("z", "pane.zoom") binds ctrl+a>z.
-- `action` is a Rex action name (with optional `args`) or a Lua function.
local function tmux_prefix(key, action, args)
  rex.bind(PREFIX .. ">" .. key, action, args)
end

tmux_prefix("s", "session.switch")
tmux_prefix("p", "client.palette.toggle")
tmux_prefix("z", "pane.zoom")
tmux_prefix("c", "client.mode.enter", { name = "copy" })

-- Prefix twice sends a real ctrl+a to the terminal (start of line), like tmux
-- send-prefix. It is a function binding, so it writes to the terminal directly.
tmux_prefix("ctrl+a", function(ctx, ev)
  rex.block.call("com.superlogical.terminal", "write", { block_id = ctx.block_id, data = "\001" })
  return true
end)

-- h/j/k/l moves the pane (same as alt+shift+cmd+arrow)
tmux_prefix("ctrl+h", "pane.move.left")
tmux_prefix("ctrl+j", "pane.move.down")
tmux_prefix("ctrl+k", "pane.move.up")
tmux_prefix("ctrl+l", "pane.move.right")

-- f floats the pane, m minimizes the floating pane
tmux_prefix("f", "pane.float")
tmux_prefix("m", "pane.minimize_floating")
