-- Rex server config (read on the server, applied to every connected client).
-- Reload after editing: rex config reload

-- Seamless C-hjkl between Neovim splits and Rex blocks, like
-- vim-tmux-navigator / herdr-splits. When the focused block runs (n)vim the
-- key falls through to it (return false); Neovim moves between its own
-- splits and calls `rex focus <dir>` at its edge (see nvim keymaps.lua).
local function is_vim(proc)
  local fg = proc and proc.foreground
  local name = fg and fg.name or ""
  return name == "nvim" or name == "vim" or name == "view" or name == "vimdiff"
end

local function navigate(dir)
  return function(ctx, ev)
    local ok, proc = pcall(rex.block.call, "com.superlogical.terminal", "process", {})
    if ok and is_vim(proc) then
      return false
    end
    rex.call("session.focus_direction", { session_id = ctx.session_id, direction = dir })
    return true
  end
end

rex.bind("ctrl+h", navigate("left"))
rex.bind("ctrl+j", navigate("down"))
rex.bind("ctrl+k", navigate("up"))
rex.bind("ctrl+l", navigate("right"))
