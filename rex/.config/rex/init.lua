-- ~/.config/rex/init.lua: Rex key bindings and resume rules.
-- Managed with stow from ~/dotfiles (branch: mac).
--
-- After editing:  rex config check && rex config reload
-- See every binding the server loaded:  rex keymap
--
-- No custom bindings yet: Rex for Mac's defaults are used as they are.
--   cmd+d / shift+cmd+d     split pane right / down
--   alt+cmd+arrows          focus the pane in that direction
--   shift+cmd+enter         zoom the focused pane
--   cmd+t / cmd+k           new tab / change session
--   shift+cmd+p             command palette
--
-- To add one:
--   rex.bind("cmd+e", "pane.zoom")
--   rex.bind("ctrl+alt+left", "pane.resize", { direction = "left" })

-- Resume rules: what comes back in each pane after the Rex server restarts.
-- See the rules in force:  rex config check
-- See why a pane's program isn't resumed:
--   rex block call -b "$REX_BLOCK" program_resume_records

-- A resumed Claude Code gets its permission checks back.
rex.set("resume.trust.claude.flags.--dangerously-skip-permissions", "drop")

-- Programs that don't report a resume command: Rex reads the pane's
-- foreground command line and runs it again. The command line must match
-- word for word, and only the flags listed here may appear.
rex.set("resume.trust.ssh", {
  command = { "ssh", rex.match.any },
  flags = { ["-A"] = "keep", ["-p"] = { "keep", values = 1 } },
  detect = true,
})
rex.set("resume.trust.lazygit", { command = { "lazygit" }, detect = true })
rex.set("resume.trust.htop", { command = { "htop" }, detect = true })
