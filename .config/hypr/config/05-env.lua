-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")


-- Default terminal for scripts (rofi applets, DMS actions): they run ${TERMINAL:-kitty}
-- `terminal` is defined in 00-vars.lua
hl.env("TERMINAL", terminal)
