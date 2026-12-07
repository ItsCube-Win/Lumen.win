<p align="center">
  <img src="https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/main/Assets/1.png" width="820" alt="Lumen UI main menu preview">
</p>

<h1 align="center">Lumen UI</h1>

<p align="center">
  <b>A calm, animated, fully customizable UI library for Roblox executors.</b><br>
  One file. No dependencies. UI only.
</p>

<p align="center">
  <img alt="version" src="https://img.shields.io/badge/version-4.0.0-blue?style=flat-square">
  <img alt="Luau" src="https://img.shields.io/badge/Luau-supported-00a2ff?style=flat-square">
  <img alt="license" src="https://img.shields.io/badge/license-MIT-green?style=flat-square">
  <img alt="stars" src="https://img.shields.io/github/stars/ItsCube-Win/Lumen.win?style=flat-square">
</p>

<p align="center">
  <a href="https://github.com/ItsCube-Win/Lumen.win/blob/main/Api/English.md"><img alt="Docs (ENG)" src="https://img.shields.io/badge/Docs-ENG-red?style=flat-square"></a>
  <a href="https://github.com/ItsCube-Win/Lumen.win/blob/main/Example.lua"><img alt="Example" src="https://img.shields.io/badge/example.lua-view-lightgrey?style=flat-square"></a>
</p>

<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="#whats-new-in-40">What's new</a> ·
  <a href="#features">Features</a> ·
  <a href="#configs">Configs</a> ·
  <a href="#themes">Themes</a> ·
  <a href="#documentation">Docs</a>
</p>

---

## Installation

```lua
local URL = "https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/refs/heads/main/Src/Lumen.win"
local Lumen = loadstring(game:HttpGet(URL))()
```

Works in any executor that supports `loadstring` and `game:HttpGet`.
Lumen uses `CoreGui` and falls back to `PlayerGui` automatically.

---

## Quick start

```lua
local URL = "https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/refs/heads/main/Src/Lumen.win"
local Lumen = loadstring(game:HttpGet(URL))()

local Window = Lumen:CreateWindow({
    Title     = "My Hub",
    SubTitle  = "v1.0",
    Hub       = "My Hub",          -- configs go to workspace/Lumen.win/My Hub/
    Icon      = "sparkles",
    Theme     = "Graphite",
    Animation = "Unfold",
    ToggleKey = Enum.KeyCode.RightShift,
    TabAlignment = "Center",       -- Left, Center, Right, Fill
    OpenButton = {
        Shape = "Pill",
        Text  = "{fps} FPS",
        Info  = { "Ping: {ping} ms", "Time: {time}" },
    },
})

local Main    = Window:AddTab({ Name = "Main", Icon = "home" })
local Section = Main:AddSection({ Name = "General", Side = "Left" })

Section:AddToggle({
    Name     = "Music",
    Flag     = "music",
    Default  = true,
    Callback = function(on) print("Music:", on) end,
})

Section:AddSlider({
    Name = "Volume", Flag = "volume",
    Min = 0, Max = 100, Default = 60, Suffix = "%",
})

Window:AddSettingsTab()   -- theme, snow, configs, auto load and more
Lumen:Notify({ Title = "Ready", Text = "Menu loaded", Type = "Success" })
```

The full annotated example lives in [`Example.lua`](https://github.com/ItsCube-Win/Lumen.win/blob/main/Example.lua).

---

## What's new in 4.0

| | |
|---|---|
| **Open button** | Choose its position, shape, icon or image, and text. Show live stats (FPS, ping, time...) on it or in a hover card |
| **Widgets** | Standalone windows for stats, pictures and small controls. They stay on screen when the main menu closes |
| **Minimize `-`** | Collapse any window to its header. The top edge never moves |
| **Keybind list** | One window that lists all your keybinds and their state |
| **Tab alignment** | `Left`, `Center` (tabs grow from the middle), `Right` or `Fill` |
| **File configs** | `workspace/Lumen.win/<Hub>/<name>.json` with auto load and auto save |
| **Smarter configs** | Window size and position, selected tab, open windows and block layout are saved too |
| **New elements** | `AddStat` (live text) and `AddImage` (asset id or link) |
| **Visual fixes** | Menus no longer overflow, popups stand out from the window |

---

## Features

**Interface**
- Tabs and two-column layout with collapsible blocks
- **Hold a block header to move it**, even into another column or a floating window
- Resizable window (drag the right corners) with a sensible default size
- Animated window, tabs, popups, dialogs and notifications; `Unfold`, `Slide` and `Zoom` open animations
- Optional snow background: gradient, square or custom image, slows down when the cursor is still

**Elements**
- Toggle, Slider, Dropdown (single and multi), ColorPicker, Keybind, Textbox, Button, ProgressBar, Label, Paragraph, Divider, Stat, Image
- Nested controls: put a ColorPicker or Keybind inside a Toggle
- `...` menus that can hold any element
- Lock an element with `SetEnabled(false)`

**Windows**
- Floating windows with the same design: add toggles, sliders and the rest, resize, pin, minimize
- Widgets that live outside the main menu
- Built-in code editor with Luau syntax highlighting; the developer decides which toggle code is editable

**Customization**
- 11 calm themes plus your own, custom accent color
- Lucide icon set (70+ icons), custom icons and images
- Settings tab in one call

---

## Open button and widgets

```lua
-- change the open button any time
Window:SetOpenButton({
    Position = "TopRight",                  -- Top, TopLeft, Left, Right, Bottom... or UDim2 / Vector2
    Shape    = "Circle",                    -- Circle, Pill, Rounded, Square
    InfoMode = "Hover",                     -- Hover, Always, Never
    ShowWhen = "Hidden",                    -- Hidden (menu closed), Always, Never
})

-- a window that stays when the menu is hidden
local Stats = Window:CreateWidget({ Title = "Stats", Position = Vector2.new(16, 16), AutoSize = true })
local Block = Stats:AddSection({ Name = "Live", Header = false })
Block:AddStat({ Text = "{fps} FPS   {ping} ms" })

-- your own values for {coins}
Lumen:RegisterStat("coins", function() return 1234 end)

-- every keybind in one window
Window:CreateKeybindList({ Title = "Keybinds" })
```

Templates: `{fps}` `{ping}` `{time}` `{date}` `{memory}` `{players}` `{name}` `{displayname}` `{placeid}` `{uptime}` `{executor}`

---

## Configs

Configs live in the executor workspace:

```
workspace/
  Lumen.win/
    My Hub/
      legit.json        saved configs
      rage.json
      autoload.txt      name of the config loaded on start
      assets/           cached images
```

```lua
Lumen:SaveConfig("legit")
Lumen:LoadConfigFile("legit")
Lumen:SetAutoload("legit")      -- loaded every time the script starts
print(table.concat(Lumen:ListConfigs(), ", "))
```

- Auto load selects the config as soon as the window is created. Values for elements created later are applied when they appear.
- A config stores values, window size and position, open windows and widgets, and block layout.
- Code from the editor is **never** saved, so a shared config can't run scripts.
- Without file functions in the executor configs stay in memory.
- The settings tab has Save, Load, Delete, Auto load, Auto save, and copy / import for sharing.

Listen to any flag change:

```lua
Lumen:OnFlagChanged(function(flag, value)
    print(flag, value)
end)
```

---

## Themes

`Graphite` (default) · `Nord` · `Slate` · `Sage` · `Sand` · `Rose` · `Mono` · `Sakura` · `Ocean` · `Mint` · `Amber`

```lua
Lumen:SetThemePreset("Nord")
Lumen:SetAccent(Color3.fromRGB(220, 60, 90))
```

Register a custom theme **before** calling `Window:AddSettingsTab()`:

```lua
Lumen.Themes.Cherry = table.clone(Lumen.Themes.Graphite)
Lumen.Themes.Cherry.Accent = Color3.fromRGB(220, 60, 90)
```

---

## Executor notes

- Files need `writefile`, `readfile`, `isfile`, `isfolder`, `makefolder`, `listfiles` and `delfile`.
- Images from links need `writefile` and `getcustomasset`. Copying configs needs `setclipboard`.
- Lumen does not hide itself from the game (no `gethui`, `protect_gui` or `cloneref`). Add that in your injector if you need it.

---

## Screenshots (older version, 2.2)

<table>
  <tr>
    <td align="center" width="50%">
      <img src="https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/main/Assets/1.png" alt="Full menu">
      <br><sub>Main menu</sub>
    </td>
    <td align="center" width="50%">
      <img src="https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/main/Assets/3.png" alt="Ocean theme">
      <br><sub>Ocean theme</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/main/Assets/2.png" alt="Closed state">
      <br><sub>Closed state</sub>
    </td>
    <td align="center" width="50%">
      <img src="https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/main/Assets/4.png" alt="Notification">
      <br><sub>Notifications</sub>
    </td>
  </tr>
</table>

---

## Documentation

Full API reference (English):

**→ [Api/English.md](https://github.com/ItsCube-Win/Lumen.win/blob/main/Api/English.md)**

Every class, method, option and default value: Window, Tab, Section, all elements, floating windows, widgets, open button, configs, themes, animations and snow.

---

## Credits

Made by **ItsCube-Win**. Icons: [Lucide](https://lucide.dev) (ISC license). Released under the MIT license.

If Lumen helps you, a star on the repo is appreciated.
