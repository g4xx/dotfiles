-- Laptop panel follows the TV:
--   TV (HDMI-A-1) plugged in -> laptop panel off
--   TV removed               -> laptop panel back on (also whenever no screen is left)
-- SUPER+S (hypr-outputs) still toggles outputs by hand.

local state = require("config/outputs_state")

local TV = "HDMI-A-1"
local PANEL = { output = "eDP-1", mode = "1920x1080@120", position = "0x0", scale = 1 }

-- The events pass an HL.Monitor userdata (tostring: "HL.Monitor(1:HDMI-A-1)").
local function monitor_name(m)
	if type(m) == "string" then return m end
	local ok, name = pcall(function() return m.name end)
	if ok and name then return name end
	return tostring(m)
end

hl.on("monitor.removed", function(m)
	local left = hl.get_monitors and hl.get_monitors() or {}
	if monitor_name(m) == TV or #left == 0 then
		hl.monitor({ output = PANEL.output, mode = PANEL.mode, position = PANEL.position, scale = PANEL.scale, disabled = false })
		state.write(PANEL.output, "on")
	end
end)

hl.on("monitor.added", function(m)
	if monitor_name(m) == TV then
		hl.monitor({ output = PANEL.output, disabled = true })
		state.write(PANEL.output, "off")
		state.write(TV, "on")
	end
end)
