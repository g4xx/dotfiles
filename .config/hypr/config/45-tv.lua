-- LG TV control through Glasshouse (~/.local/bin/tv)
local tv = "~/.local/bin/tv"

hl.bind(mainMod .. " + ALT + up", hl.dsp.exec_cmd(tv .. " vol up"), { repeating = true, description = "TV: Volume" })
hl.bind(mainMod .. " + ALT + down", hl.dsp.exec_cmd(tv .. " vol down"), { repeating = true, description = "TV: Volume" })
hl.bind(mainMod .. " + ALT + M", hl.dsp.exec_cmd(tv .. " mute"), { description = "TV: Mute" })
hl.bind(mainMod .. " + ALT + O", hl.dsp.exec_cmd(tv .. " screen"), { description = "TV: Screen on / off" })
hl.bind(mainMod .. " + ALT + I", hl.dsp.exec_cmd(tv .. " hdmi1"), { description = "TV: Switch to HDMI 1" })
