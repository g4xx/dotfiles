------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- On/off state is restored from config/outputs_state.lua, so a reload keeps the
-- current setup. A saved "off" is only applied if another connected screen stays on.
local state = require("config/outputs_state")

local outputs = {
	{ output = "eDP-1", mode = "1920x1080@120", position = "0x0", scale = "1" },
	{ output = "HDMI-A-1", mode = "2560x1440@120", position = "1920x0", scale = "1.6" },
}

local saved = state.read()
local any_on = false
for _, o in ipairs(outputs) do
	o.disabled = saved[o.output] == "off"
	if not o.disabled and state.connected(o.output) then any_on = true end
end
if not any_on then
	outputs[1].disabled = false -- never start without a screen: laptop panel on
end

for _, o in ipairs(outputs) do
	hl.monitor(o)
end
