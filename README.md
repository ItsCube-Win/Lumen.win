<p align="center">
  <img src="https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/main/Assets/1.png" width="820" alt="Lumen UI — main menu preview">
</p>

<h1 align="center">Lumen UI</h1>

<p align="center">
  By ItsCube-Win
</p>

<p align="center">
  <img alt="version" src="https://img.shields.io/badge/version-2.2-blue?style=flat-square">
  <img alt="Luau" src="https://img.shields.io/badge/Luau-supported-00a2ff?style=flat-square">
  <img alt="license" src="https://img.shields.io/badge/license-MIT-green?style=flat-square">
</p>

<p align="center">
  <a href="https://github.com/ItsCube-Win/Lumen.win/blob/main/Api/English.md"><img alt="Dosc (ENG)" src="https://img.shields.io/badge/Dosc-ENG-red?style=flat-square"></a>
  <a href="https://github.com/ItsCube-Win/Lumen.win/blob/main/Example.lua"><img alt="Example" src="https://img.shields.io/badge/example.lua-view-lightgrey?style=flat-square"></a>
</p>

---

## Features

- **One-file library** — no dependencies, loaded with `loadstring`
- **Fully animated** — window, tabs, sections, popups, dialogs, notifications
- **3 window animations** — `Unfold`, `Slide`, `Zoom`
- **5 ready themes** — `Sakura`, `Ocean`, `Mint`, `Amber`, `Mono`
- **Full element set** — Toggle, Slider, Dropdown (single & multi), ColorPicker, Keybind, Textbox, Button, ProgressBar, Label, Paragraph, Divider
- **Nested controls** — attach a ColorPicker or Keybind directly inside a Toggle
- **Flags & configs** — every element with a `Flag` is saved to JSON and can be exported / imported at runtime
- **Lucide icon set** — 60+ built-in icons, plus support for custom ones and sprite sheets
- **Optional snow effect**, backdrop dim, and background blur
- **Settings tab generator** — one call gives you theme, accent, animation, key, snow, config and unload controls

---

## Installation

```lua
local URL = "https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/refs/heads/main/Src/Lumen.win"
local Lumen = loadstring(game:HttpGet(URL))()
```

Works in any executor that supports `loadstring` and `game:HttpGet`. Lumen prefers `CoreGui` and falls back to `PlayerGui` automatically.

---

## Quick start

```lua
local URL = "https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/refs/heads/main/Src/Lumen.win"
local Lumen = loadstring(game:HttpGet(URL))()

local Window = Lumen:CreateWindow({
    Title     = "My Hub",
    SubTitle  = "v1.0",
    Icon      = "sparkles",
    Theme     = "Sakura",
    Animation = "Unfold",
    ToggleKey = Enum.KeyCode.RightShift,
})

local Main = Window:AddTab({ Name = "Main", Icon = "home" })
local Section = Main:AddSection({ Name = "General", Side = "Left" })

Section:AddToggle({
    Name     = "Music",
    Flag     = "music",
    Default  = true,
    Callback = function(on) print("Music:", on) end,
})

Section:AddSlider({
    Name     = "Volume",
    Flag     = "volume",
    Min      = 0,
    Max      = 100,
    Default  = 60,
    Suffix   = "%",
})

Window:AddSettingsTab()
Lumen:Notify({ Title = "Ready", Text = "Menu loaded", Type = "Success" })
```

The full annotated example (every element type) lives in [`example.lua`](https://github.com/ItsCube-Win/Lumen.win/blob/main/Example.lua).

---

## Screenshots ( V2.2.0 OLD )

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

Full API reference (Only English):

**→ [Api/English.md](https://github.com/ItsCube-Win/Lumen.win/blob/main/Api/English.md)**

Every class, method, option, and default value — Window, Tab, Section, all element types, notifications, configs, themes, animations, snow.
In future i'm change this block ❤

---

## Themes

| Name | Accent |
|---|---|
| `Sakura` | pink |
| `Ocean` | blue |
| `Mint` | green |
| `Amber` | orange |
| `Mono` | gray |

Apply at runtime:

```lua
Lumen:SetThemePreset("Ocean")
Lumen:SetAccent(Color3.fromRGB(220, 60, 90))
```

Register a custom theme **before** calling `Window:AddSettingsTab()`:

```lua
Lumen.Themes.Cherry = table.clone(Lumen.Themes.Sakura)
Lumen.Themes.Cherry.Accent = Color3.fromRGB(220, 60, 90)
```

---

## Configs

Every element with a `Flag` is saved to `Lumen.Flags` and included in the config JSON:

```lua
local json = Lumen:GetConfig()
Lumen:LoadConfig(json)
Lumen:ResetConfig()
```

Listen to any flag change:

```lua
Lumen:OnFlagChanged(function(flag, value)
    print(flag, value)
end)
```

---
