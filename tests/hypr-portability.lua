-- Run from the repository root. Never execute the actual private modules.
local function check(name, installed)
    local requested, monitors = 0, {}
    local env = {
        pcall = pcall,
        require = function(module)
            assert(module == "./" .. name .. "_local")
            requested = requested + 1
            if not installed then
                error("module '" .. module .. "' not found", 0)
            end
            -- Hyprland logs module execution errors and returns an empty
            -- table. A failed layout must not add a second monitor rule.
            if installed == "broken" then return {} end
            return true
        end,
        hl = {
            monitor = function(rule) table.insert(monitors, rule) end,
            config = function() end,
            on = function() error("no startup commands in shared defaults") end,
        },
    }
    assert(loadfile("hyprland/.config/hypr/" .. name .. ".lua", "t", env))()
    assert(requested == 1)
    if name == "monitors" and not installed then
        assert(#monitors == 1)
        local rule = monitors[1]
        assert(rule.output == "" and rule.mode == "preferred")
        assert(rule.position == "auto" and not rule.mirror)
    else
        assert(#monitors == 0)
    end
end

for _, name in ipairs({ "autostart", "monitors" }) do
    check(name, false)
    check(name, true)
    check(name, "broken")
end
