-- Loads every keybinding module. Add new files in this folder here.
--   general.lua          keys bound to a Rex action, incl. the ctrl+a prefix
--   clear_screen.lua     cmd+k clears the screen
--   neovim_navigate.lua  ctrl+h/j/k/l move between nvim splits and Rex panes
require("keybindings.general")
require("keybindings.clear_screen")
require("keybindings.neovim_navigate")
