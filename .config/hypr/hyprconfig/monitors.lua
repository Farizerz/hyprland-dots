local monitorState = require("./hyprconfig/monitor-state")

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1.5,
})

local monitorConfigPath = os.getenv("HOME") .. "/.config/hypr/hyprconfig/monitor-sources.conf"
local monitorConfig, err = io.open(monitorConfigPath, "r")
if not monitorConfig then
    error(err)
end

local function trim(value)
    return (value:gsub("^%s+", ""):gsub("%s+$", ""))
end

for line in monitorConfig:lines() do
    local output, mode, position, scale = line:match("^%s*monitor%s*=%s*([^,]*),%s*([^,]+),%s*([^,]+),%s*([^#]+)")
    if output then
        output = trim(output)
        local spec = {
            output = output,
            mode = trim(mode),
            position = trim(position),
            scale = tonumber(trim(scale)) or trim(scale),
        }

        if output:match("^eDP") or output:match("^LVDS") or output:match("^DSI") then
            spec.disabled = monitorState.internal_disabled
        end

        hl.monitor(spec)
    end
end
monitorConfig:close()

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})
