-- ============================================================
--  LUMEN UI 2.2 — FULL TUTORIAL EXAMPLE
--  Every block below is commented so you can read top-to-bottom
--  and understand what each part does.
-- ============================================================


-- ============================================================
--  STEP 1 — LOAD THE LIBRARY
--  Lumen is a single script file hosted on GitHub.
--  We fetch it with game:HttpGet and run it with loadstring.
--  The trailing "()" executes the returned function, giving us
--  the Lumen table that exposes every method (CreateWindow, Notify, …).
--  NOTE: only one window can exist at a time — calling
--        CreateWindow again will destroy the previous one.
-- ============================================================
local URL = "https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/refs/heads/main/Src/Lumen.win"
local Lumen = loadstring(game:HttpGet(URL))()


-- ============================================================
--  STEP 2 — CREATE THE WINDOW
--  This is the framed box that holds every tab, section and element.
--  Every option is optional; the defaults shown here are already
--  what Lumen uses if you don't pass anything.
--
--    Title       — the big text in the header
--    SubTitle    — small text next to the title
--    Icon        — built-in icon name (see §13) or "rbxassetid://…"
--    Size        — Vector2, shrinks automatically on small screens
--    MinSize     — smallest size when resizing by the corner
--    Resizable   — true = user can drag the corner to resize
--    ToggleKey   — key that opens / closes the menu
--    Footer      — text in the bottom bar
--    Theme       — preset name: Sakura | Ocean | Mint | Amber | Mono
--    Animation   — how the window appears: Unfold | Slide | Zoom
--    Backdrop    — darkens the game behind the menu
--    Blur        — blurs the game (BlurEffect in Lighting)
--    Snow        — false = off, table = custom snow params (§12)
-- ============================================================
local Window = Lumen:CreateWindow({
    Title     = "Lumen",
    SubTitle  = "demo",
    Icon      = "sparkles",
    Size      = Vector2.new(640, 460),
    MinSize   = Vector2.new(500, 320),
    Resizable = true,
    ToggleKey = Enum.KeyCode.RightShift,
    Footer    = "RightShift — hide menu",
    Theme     = "Sakura",
    Animation = "Unfold",
    Backdrop  = true,
    Blur      = true,
    Snow      = { Count = 80, Speed = 1, Wind = 0.3 },
})


-- ============================================================
--  STEP 3 — ADD A TAB
--  Tabs are the buttons in the top bar. Each tab is its own page.
--  Icon is optional — grab the list of names with:
--      print(table.concat(Lumen:GetIcons(), ", "))
--  You can switch tabs from code:
--      Window:SelectTab(Main)   or   Main:Select()
-- ============================================================
local Main = Window:AddTab({ Name = "Main", Icon = "home" })


-- ============================================================
--  STEP 4 — ADD A SECTION
--  Sections are titled groups that hold elements.
--  Each tab has two columns: "Left" and "Right".
--  Sections stack top-to-bottom in their column.
--
--    Collapsible — user can fold it by clicking the header
--    Collapsed   — start folded (true) or unfolded (false)
-- ============================================================
local General = Main:AddSection({
    Name        = "Elements",
    Icon        = "layout-grid",
    Side        = "Left",
    Collapsible = true,
    Collapsed   = false,
})


-- ============================================================
--  STEP 5 — TOGGLE
--  A switch. Callback receives a boolean (true when on).
--  "Flag" is the unique ID used by the config system (§8).
--  "Tooltip" appears on hover.
--
--  We keep the returned handle in `music` so we can:
--    - attach child controls (see STEP 5b)
--    - call music:Toggle() / music:Set(false) / music:Get() later
-- ============================================================
local music = General:AddToggle({
    Name     = "Music",
    Flag     = "music",
    Default  = true,
    Tooltip  = "Hover tooltip",
    Callback = function(on)
        print("Music:", on)
    end,
})

-- 5b — NESTED CONTROLS
-- A Toggle can host a ColorPicker and/or a Keybind directly under itself.
-- They render as small buttons inside the toggle row.
-- A nested Keybind actually toggles the parent toggle when pressed.
music:AddKeybind({
    Default = Enum.KeyCode.M,
    Mode    = "Toggle",   -- Toggle | Hold | Press
    Flag    = "musicKey",
})


-- ============================================================
--  STEP 6 — SLIDER
--  Numeric input with drag, click-to-edit and optional suffix.
--
--    Min / Max — numeric range
--    Step      — increment when dragging (1 = whole numbers)
--    Suffix    — string appended to the value, e.g. "%" or " FPS"
--  Callback receives a number.
-- ============================================================
General:AddSlider({
    Name     = "Volume",
    Flag     = "volume",
    Min      = 0,
    Max      = 100,
    Default  = 60,
    Step     = 1,
    Suffix   = "%",
    Callback = function(value)
        print("Volume:", value)
    end,
})


-- ============================================================
--  STEP 7 — DROPDOWN (single choice)
--  Options is a list of strings.
--  Callback receives the selected string (or nil if cleared).
-- ============================================================
General:AddDropdown({
    Name     = "Quality",
    Flag     = "quality",
    Options  = { "Low", "Medium", "High", "Ultra" },
    Default  = "High",
    Callback = print,
})


-- ============================================================
--  STEP 8 — DROPDOWN (multi choice)
--  Set Multi = true. Default becomes a list of strings.
--  Callback receives a list of selected strings.
--  Manage options later with:
--      dd:AddOption("Name") / dd:RemoveOption("Name") / dd:SetOptions({…})
-- ============================================================
General:AddDropdown({
    Name     = "HUD Elements",
    Flag     = "hud",
    Multi    = true,
    Options  = { "Minimap", "Chat", "Quests", "Inventory" },
    Default  = { "Minimap", "Chat" },
    Callback = function(list)
        print(table.concat(list, ", "))
    end,
})


-- ============================================================
--  STEP 9 — TEXTBOX
--  Callback fires when the user loses focus on the box.
--
--    Placeholder — gray hint text when empty
--    Numeric     — true = only accept digits
--  Later: box:Focus() / box:SetPlaceholder("new hint")
-- ============================================================
General:AddTextbox({
    Name        = "Menu nickname",
    Placeholder = "type here",
    Flag        = "nickname",
    Callback    = print,
})


-- ============================================================
--  STEP 10 — SECOND SECTION (right column)
--  Same tab, other column. This is how you split content
--  side-by-side inside one tab.
-- ============================================================
local Look = Main:AddSection({
    Name = "Colors",
    Icon = "palette",
    Side = "Right",
})


-- ============================================================
--  STEP 11 — COLOR PICKER
--  Callback receives (Color3, alpha) where alpha is 0..1.
--  Handy extras on the handle:
--      picker:GetHex()            → "#RRGGBB"
--      picker:SetHex("#ff0055")   → false if invalid
--      picker:GetAlpha()          → 0..1
-- ============================================================
Look:AddColorPicker({
    Name     = "Ambient color",
    Flag     = "ambient",
    Default  = Color3.fromRGB(120, 140, 255),
    Alpha    = 1,
    Callback = function(color)
        game:GetService("Lighting").Ambient = color
    end,
})


-- ============================================================
--  STEP 12 — TOGGLE + NESTED COLOR PICKER
--  Classic pattern: a switch that enables a color.
--  The nested picker has its own Flag so it also saves to config.
-- ============================================================
local tint = Look:AddToggle({ Name = "HUD tint", Flag = "tint" })
tint:AddColorPicker({
    Default = Color3.fromRGB(90, 220, 160),
    Alpha   = 0.6,
    Flag    = "tintColor",
})


-- ============================================================
--  STEP 13 — ACTION SECTION
--  Another right-column section for buttons, keybinds and info text.
-- ============================================================
local Actions = Main:AddSection({
    Name = "Actions",
    Icon = "zap",
    Side = "Right",
})


-- ============================================================
--  STEP 14 — BUTTON
--  Callback receives no arguments.
--  You can also trigger it from code with:  btn:Fire()
-- ============================================================
Actions:AddButton({
    Name     = "Show notification",
    Icon     = "bell",
    Callback = function()
        Lumen:Notify({
            Title    = "Done",
            Text     = "Everything works!",
            Type     = "Success",   -- Info | Success | Warning | Error
            Duration = 4,           -- seconds
        })
    end,
})


-- ============================================================
--  STEP 15 — KEYBIND (standalone)
--  Modes:
--    Toggle — callback gets true/false alternately
--    Hold   — true on press, false on release
--    Press  — true on every press
--  In the menu: Backspace / Escape clears the key,
--               left click cancels picking.
-- ============================================================
Actions:AddKeybind({
    Name     = "Quick action",
    Default  = Enum.KeyCode.G,
    Mode     = "Press",
    Callback = function()
        Lumen:Notify({ Title = "Keybind", Text = "Bind triggered" })
    end,
})


-- ============================================================
--  STEP 16 — DIVIDER + PARAGRAPH (static content)
--  Divider   — horizontal line, returns a Frame if you need it
--  Paragraph — { Title, Text } block of static text
--  Label     — one line of text:  Section:AddLabel("Text")
-- ============================================================
Actions:AddDivider()
Actions:AddParagraph({
    Title = "About",
    Text  = "The window can be dragged by its header.",
})


-- ============================================================
--  STEP 17 — COLLAPSED SECTION (closed by default)
--  Good place for less-used or advanced controls.
-- ============================================================
local Extra = Main:AddSection({
    Name      = "Extra",
    Icon      = "wrench",
    Side      = "Left",
    Collapsed = true,
})


-- ============================================================
--  STEP 18 — PROGRESS BAR
--  Read-only display; NOT saved to config.
--  Update it with :Set(number). Read it with :Get().
-- ============================================================
local progress = Extra:AddProgressBar({
    Name    = "Progress",
    Max     = 100,
    Default = 25,
    Suffix  = "%",
})

Extra:AddButton({
    Name     = "Add 25%",
    Icon     = "plus",
    Callback = function()
        -- Loop back to 0 when we hit 100
        progress:Set(progress:Get() >= 100 and 0 or progress:Get() + 25)
    end,
})


-- ============================================================
--  STEP 19 — DISABLING AN ELEMENT
--  :SetEnabled(false) blocks USER interaction only.
--  Calling :Set() from code still works on a disabled element.
-- ============================================================
local locked = Extra:AddSlider({
    Name    = "Locked slider",
    Min     = 0,
    Max     = 10,
    Default = 5,
})
locked:SetEnabled(false)

Extra:AddToggle({
    Name     = "Unlock slider",
    Callback = function(on)
        locked:SetEnabled(on)
    end,
})


-- ============================================================
--  STEP 20 — MODAL DIALOG
--  Window:Dialog returns a close() function you can call manually.
--  Buttons: Primary = true highlights it as the "confirm" action.
--  Clicking Cancel/outside just closes without calling Callback.
-- ============================================================
Extra:AddButton({
    Name     = "Open dialog",
    Icon     = "info",
    Callback = function()
        Window:Dialog({
            Title = "Reset settings?",
            Text  = "All flagged elements will return to their defaults.",
            Buttons = {
                { Text = "Cancel" },
                {
                    Text     = "Reset",
                    Primary  = true,
                    Callback = function()
                        Lumen:ResetConfig()
                    end,
                },
            },
        })
    end,
})


-- ============================================================
--  STEP 21 — GLOBAL FLAG LISTENER
--  Fires for EVERY flag change: sliders, toggles, dropdowns,
--  color pickers, keybinds, and the settings tab's own flags.
--  Perfect for saving state on change.
-- ============================================================
Lumen:OnFlagChanged(function(flag, value)
    print("Changed", flag, value)
end)


-- ============================================================
--  STEP 22 — SETTINGS TAB (built-in)
--  One call gives you a whole tab with:
--    theme picker, accent color, animation, menu key,
--    snow settings, config save/load, unload button.
--  Call this AFTER registering any custom themes (§11 in docs),
--  because the tab snapshots the theme list on creation.
-- ============================================================
Window:AddSettingsTab()


-- ============================================================
--  STEP 23 — UNLOAD HOOK
--  Runs after Lumen:Unload() finishes removing the UI.
--  Use it to clear your own connections, save config, etc.
-- ============================================================
Lumen.OnUnload = function()
    print("Interface unloaded")
end


-- ============================================================
--  STEP 24 — WELCOME NOTIFICATION
-- ============================================================
Lumen:Notify({
    Title = "Lumen",
    Text  = "Interface loaded",
    Type  = "Info",
})
