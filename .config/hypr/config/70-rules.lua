hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

hl.window_rule({
	match = { class = "UnrealEditor", title = "^\\w*$" },
	no_initial_focus = true,
	no_anim = true,
	min_size = "400 700",
})

hl.window_rule({
	name = "float-bluetooth",
	match = { class = "^(blueman-manager)$" },
	float = true,
	size = "400 400",
	center = true,
})

hl.window_rule({
	name = "float-rider-welcome",
	match = { class = "^(jetbrains-rider)$", title = "^(Welcome to JetBrains Rider)$" },
	float = true,
	size = "600 600",
	center = true,
})

-- hl.window_rule({
-- 	name = "bitwarden-login",
-- 	match = {
-- 		class = "^(firefox)$",
-- 		title = ".*Bitwarden Password Manager.*",
-- 	},
-- 	float = true,
-- 	size = "800 600",
-- 	center = true,
-- })

hl.window_rule({
	name = "pulseaudio-volume-control",
	match = {
		class = "^(org.pulseaudio.pavucontrol)$",
		title = "^(Volume Control)$",
	},
	float = true,
	size = "600 400",
	center = true,
})

hl.window_rule({
	name = "floatbtop",
	match = { class = "^(floatbtop)$" },
	float = true,
	size = "900 600",
})

-- hl.window_rule({
-- 	name = "gow-background",
-- 	match = { class = "^(PS2-Recomp).*" },
-- 	workspace = "9 silent",
-- 	no_initial_focus = true,
-- 	no_focus = true,
-- })

hl.window_rule({
	name = "float-pin-android",
	match = { class = "^(scrcpy)$" },
	float = true,
	pin = true,
	size = "380 820",
	-- top-right corner; uses the fixed width (380 + 20 gap) since window_w is scrcpy's pre-resize width
	move = "monitor_w-400 50",
})

-- Fixed workspace per app (toggle with Super+W); browser/Joplin open silently, terminals take you along
local appWorkspaceRules = {
	hl.window_rule({ name = "ws-browser", match = { class = "^(firefox)$" }, workspace = "1 silent" }),
	hl.window_rule({ name = "ws-terminal", match = { class = "^(kitty|Alacritty|foot)$" }, workspace = "2" }),
	hl.window_rule({ name = "ws-joplin", match = { class = "^(appimagekit-joplin)$" }, workspace = "3 silent" }),
}
local appWorkspacesOn = true

hl.bind(mainMod .. " + W", function()
	appWorkspacesOn = not appWorkspacesOn
	for _, rule in ipairs(appWorkspaceRules) do
		rule:set_enabled(appWorkspacesOn)
	end
	hl.exec_cmd(
		"notify-send 'App workspaces' '"
			.. (appWorkspacesOn and "ON: apps open on their own workspace" or "OFF: apps open here")
			.. "'"
	)
end, { description = "Workspaces: Apps open on their own workspace, on / off" })

-- Joplin always fullscreen (independent of the Super+W toggle)
hl.window_rule({
	name = "joplin-fullscreen",
	match = { class = "^(appimagekit-joplin)$" },
	fullscreen = true,
})
