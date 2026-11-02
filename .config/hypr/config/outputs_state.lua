-- Remembers which outputs are on/off across Hyprland reloads and restarts.
-- File format (also written by ~/.local/bin/hypr-outputs): one "NAME=on|off" per line.

local M = {}

M.FILE = os.getenv("HOME") .. "/.local/state/hypr/outputs"

function M.read()
	local saved = {}
	local f = io.open(M.FILE, "r")
	if not f then return saved end
	for line in f:lines() do
		local name, state = line:match("^([^=]+)=(%a+)$")
		if name then saved[name] = state end
	end
	f:close()
	return saved
end

function M.write(name, state)
	local saved = M.read()
	saved[name] = state
	local f = io.open(M.FILE, "w")
	if not f then return end
	for n, s in pairs(saved) do f:write(n .. "=" .. s .. "\n") end
	f:close()
end

-- Physically connected? Read from sysfs, because Hyprland's monitor list is
-- not complete yet while the config loads at startup.
function M.connected(name)
	for card = 0, 9 do
		local f = io.open("/sys/class/drm/card" .. card .. "-" .. name .. "/status", "r")
		if f then
			local status = f:read("*l")
			f:close()
			return status == "connected"
		end
	end
	return false
end

return M
