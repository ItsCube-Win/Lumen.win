--[[
    Lumen UI 2.2 — clean starter example
    Everything below is real API from the current source.
    Read top-to-bottom: load → window → tab → section → elements.
]]

-- 1. Load the library
local URL = "https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/refs/heads/main/Src/Lumen.win"
local Lumen = loadstring(game:HttpGet(URL))()


-- 2. Create the window
local Window = Lumen:CreateWindow({
    Title     = "Lumen",
    SubTitle  = "demo",
    Icon      = "sparkles",
    Size      = Vector2.new(640, 460),
    MinSize   = Vector2.new(500, 320),
    Resizable = true,
    ToggleKey = Enum.KeyCode.RightShift,
    Footer    = "RightShift — toggle menu",
    Theme     = "Sakura",     -- Sakura | Ocean | Mint | Amber | Mono
    Animation = "Unfold",     -- Unfold | Slide | Zoom
    Backdrop  = true,
    Blur      = true,
    Snow      = { Count = 80, Speed = 1, Wind = 0.3 },   -- false to disable
})


-- 3. Add a tab and a section
local Main    = Window:AddTab({ Name = "Main", Icon = "home" })
local General = Main:AddSection({
    Name        = "General",
    Icon        = "layout-grid",
    Side        = "Left",     -- "Left" | "Right"
    Collapsible = true,
    Collapsed   = false,
})


-- 4. Toggle (+ nested keybind and color picker)
local music = General:AddToggle({
    Name     = "Music",
    Flag     = "music",       -- unique id used by config system
    Default  = true,
    Tooltip  = "Hover tooltip",
    Callback = function(on) print("Music:", on) end,
})
music:AddKeybind({ Default = Enum.KeyCode.M, Mode = "Toggle", Flag = "musicKey" })
music:AddColorPicker({ Default = Color3.fromRGB(255, 255, 255), Flag = "musicColor" })


-- 5. Slider
General:AddSlider({
    Name     = "Volume",
    Flag     = "volume",
    Min      = 0,
    Max      = 100,
    Default  = 60,
    Step     = 1,
    Suffix   = "%",
    Callback = function(v) print("Volume:", v) end,
})


-- 6. Dropdown (single choice)
General:AddDropdown({
    Name     = "Quality",
    Flag     = "quality",
    Options  = { "Low", "Medium", "High", "Ultra" },
    Default  = "High",
    Callback = print,
})


-- 7. Dropdown (multi choice)
General:AddDropdown({
    Name     = "HUD Elements",
    Flag     = "hud",
    Multi    = true,
    Options  = { "Minimap", "Chat", "Quests", "Inventory" },
    Default  = { "Minimap", "Chat" },
    Callback = function(list) print(table.concat(list, ", ")) end,
})


-- 8. Textbox
General:AddTextbox({
    Name        = "Nickname",
    Flag        = "nickname",
    Placeholder = "type here",
    Callback    = print,      -- fires on focus loss
})


-- 9. Second section in the right column
local Look = Main:AddSection({ Name = "Colors", Icon = "palette", Side = "Right" })

Look:AddColorPicker({
    Name     = "Ambient",
    Flag     = "ambient",
    Default  = Color3.fromRGB(120, 140, 255),
    Alpha    = 1,
    Callback = function(color) game:GetService("Lighting").Ambient = color end,
})


-- 10. Buttons + standalone keybind
local Actions = Main:AddSection({ Name = "Actions", Icon = "zap", Side = "Right" })

Actions:AddButton({
    Name     = "Show notification",
    Icon     = "bell",
    Callback = function()
        Lumen:Notify({ Title = "Done", Text = "Everything works!", Type = "Success", Duration = 4 })
    end,
})

Actions:AddKeybind({
    Name     = "Quick action",
    Default  = Enum.KeyCode.G,
    Mode     = "Press",       -- Toggle | Hold | Press
    Callback = function(state) print("Keybind pressed:", state) end,
})

Actions:AddDivider()
Actions:AddParagraph({ Title = "About", Text = "Drag the header to move the window." })


-- 11. Progress bar + disable/enable pattern
local Extra = Main:AddSection({ Name = "Extra", Icon = "wrench", Side = "Left", Collapsed = true })

local progress = Extra:AddProgressBar({ Name = "Progress", Max = 100, Default = 25, Suffix = "%" })
Extra:AddButton({
    Name = "Add 25%",
    Icon = "plus",
    Callback = function()
        progress:Set(progress:Get() >= 100 and 0 or progress:Get() + 25)
    end,
})

local locked = Extra:AddSlider({ Name = "Locked slider", Min = 0, Max = 10, Default = 5 })
locked:SetEnabled(false)
Extra:AddToggle({
    Name     = "Unlock slider",
    Callback = function(on) locked:SetEnabled(on) end,
})


-- 12. Modal dialog
Extra:AddButton({
    Name = "Open dialog",
    Icon = "info",
    Callback = function()
        Window:Dialog({
            Title = "Reset settings?",
            Text  = "All flagged elements return to their defaults.",
            Buttons = {
                { Text = "Cancel" },
                { Text = "Reset", Primary = true, Callback = function() Lumen:ResetConfig() end },
            },
        })
    end,
})


-- 13. Listen to every flag change (useful for save-on-change)
Lumen:OnFlagChanged(function(flag, value)
    print("Changed", flag, value)
end)


-- 14. Built-in settings tab (theme / animation / key / snow / config / unload)
Window:AddSettingsTab()


-- 15. Unload hook and welcome toast
Lumen.OnUnload = function()
    print("Interface unloaded")
end

Lumen:Notify({ Title = "Lumen", Text = "Interface loaded", Type = "Info" })
