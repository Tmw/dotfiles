-- cmd+k: clear the screen (Rex's default for cmd+k is the session switcher).
-- Writes ctrl+l (form feed) straight to the terminal. pane.send_key would send it
-- as a key press, which the ctrl+l pane-navigation binding would catch.
rex.bind("cmd+k", function(ctx, ev)
  rex.block.call("com.superlogical.terminal", "write", { block_id = ctx.block_id, data = "\f" })
  return true
end)
