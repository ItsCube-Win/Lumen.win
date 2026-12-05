# Lumen UI 3.0: API reference

- [Loading](#loading)
- [Library](#library)
- [Window](#window)
- [Tab](#tab)
- [Section (block)](#section-block)
- [Common element methods](#common-element-methods)
- [Elements](#elements)
- ["..." menus](#-menus)
- [Floating windows](#floating-windows)
- [Code and editor](#code-and-editor)
- [Moving blocks and layout](#moving-blocks-and-layout)
- [Notifications](#notifications)
- [Configs and flags](#configs-and-flags)
- [Themes and icons](#themes-and-icons)
- [Animations](#animations)
- [Snow](#snow)

## Loading

```lua
local URL = "https://raw.githubusercontent.com/ItsCube-Win/Assets/refs/heads/main/Library/Lumen.gg"
local Lumen = loadstring(game:HttpGet(URL))()
```

Hierarchy: `Library > Window > Tab or floating window > Section > Element`.
Only one main window exists: calling `CreateWindow` again removes the old one.
Callbacks run in their own thread. An error inside one is reported with `warn` and does not break the menu.

## Library

### `Lumen:CreateWindow(options) -> Window`

| Field | Type | Default | Description |
|---|---|---|---|
| `Title` | string | `"Lumen"` | Title |
| `SubTitle` | string | `""` | Text next to the title |
| `Icon` | string | `"sparkles"` | Icon name or `rbxassetid://` |
| `Footer` | string | `"Lumen UI"` | Footer text |
| `Size` | Vector2 | `633, 766` | Window size. On a short screen the height shrinks (down to 460), on small screens the window scales |
| `Resizable` | bool | `true` | Drag the top right or bottom right corner |
| `MinSize` | Vector2 | `500, 320` | Minimum size (never larger than `Size`) |
| `MaxSize` | Vector2 | none | Maximum size |
| `ToggleKey` | Enum.KeyCode | `RightShift` | Show / hide key |
| `Theme` | string | `"Graphite"` | Built-in theme name |
| `Accent` | Color3 | from theme | Accent color |
| `Animation` | string | `"Unfold"` | `Unfold`, `Slide`, `Zoom` |
| `Backdrop` | bool | `true` | Dim the background |
| `Blur` | bool | `true` | BlurEffect in Lighting |
| `Snow` | bool / table | on | `false` turns it off, a table sets [snow options](#snow) |

### Methods

| Method | Returns | Description |
|---|---|---|
| `Lumen:Notify(options)` | handle | Notification |
| `Lumen:GetElement(flag)` | Element / nil | Element by flag |
| `Lumen:SetFlag(flag, value, silent?)` | bool | Set a value by flag |
| `Lumen:OnFlagChanged(fn(flag, value))` | unsubscribe function | Watch every flag |
| `Lumen:GetConfig()` | string | JSON config (values and block layout) |
| `Lumen:LoadConfig(json)` | bool | Apply a config |
| `Lumen:ResetConfig()` | | Restore default values |
| `Lumen:GetLayout()` / `Lumen:SetLayout(table)` | table / bool | Block positions |
| `Lumen:ResetLayout()` | | Put every block back |
| `Lumen:OnLayoutChanged(fn)` | | A block or floating window was moved |
| `Lumen:SetTheme(table)` | | Change some theme colors |
| `Lumen:SetThemePreset(name)` | bool | Apply a built-in theme |
| `Lumen:SetAccent(color)` | | Change the accent |
| `Lumen:Highlight(source)` | string | Luau source as RichText |
| `Lumen:AddIcon(name, assetId, rectOffset?, rectSize?)` | | Register an icon |
| `Lumen:GetIcons()` | {string} | Icon names |
| `Lumen:Unload(instant?)` | | Remove the interface. Without `true` it animates out |

Fields: `Lumen.Flags`, `Lumen.Theme`, `Lumen.Themes`, `Lumen.SyntaxColors`, `Lumen.Window`, `Lumen.Version`.
`Lumen.OnUnload = function() end` runs after removal.

## Window

| Method | Description |
|---|---|
| `Window:AddTab({ Name, Icon? })` -> Tab | New tab |
| `Window:AddSettingsTab()` -> Tab | Theme, accent, animation, menu key, snow, config, layout reset, unload |
| `Window:GetTab(name)` -> Tab / nil | Find a tab |
| `Window:SelectTab(tab)` | Open a tab |
| `Window:CreatePanel(options)` -> Panel | [Floating window](#floating-windows) |
| `Window:GetPanels()` | List of floating windows |
| `Window:CreateEditor(options)` -> editor | [Code editor window](#code-and-editor) |
| `Window:Toggle()` | Show / hide |
| `Window:SetOpen(bool, onHidden?)` | `onHidden` runs after the closing animation |
| `Window:IsOpen()` -> bool | |
| `Window:OnOpenChanged(fn(isOpen))` | |
| `Window:SetMinimized(bool)` | Collapse to the header (ignored during an animation) |
| `Window:SetAnimation(name)` | `Unfold`, `Slide`, `Zoom` |
| `Window:SetTitle(text)` / `SetSubTitle(text)` / `SetFooter(text)` | Texts |
| `Window:SetToggleKey(keyCode)` | Menu key. With a settings tab prefer `Lumen:SetFlag("_menuKey", keyCode)` |
| `Window:SetSize(vector2, instant?)` / `GetSize()` | Size. The top left corner stays |
| `Window:SetResizable(bool)` | Allow resizing with the mouse |
| `Window:OnResized(fn(size))` | Called continuously while resizing |
| `Window:SetPosition(udim2)` | Position of the top middle of the window |
| `Window:Center()` | Center the window |
| `Window:SetSnow(bool)` / `IsSnowEnabled()` | Snow on or off |
| `Window:SetSnowOptions(table)` / `GetSnowOptions()` | [Snow options](#snow) |
| `Window:SetSnowImage(id)` -> bool | Custom snowflake image |
| `Window:Dialog(options)` -> close() | Modal dialog |

`Window.Mount` is `"CoreGui"` or `"PlayerGui"`.

```lua
Window:Dialog({
    Title = "Are you sure?",
    Text = "This cannot be undone.",
    Buttons = {
        { Text = "Cancel" },
        { Text = "Yes", Primary = true, Callback = function() print("yes") end },
    },
})
```

## Tab

| Method | Description |
|---|---|
| `Tab:AddSection(options)` -> Section | New block |
| `Tab:GetSection(name)` -> Section / nil | |
| `Tab:Select()` | |
| `Tab:SetName(text)` | |
| `Tab:SetVisible(bool)` | |

## Section (block)

| Field | Default | Description |
|---|---|---|
| `Name` | required | Header |
| `Side` | `"Left"` | `"Left"` or `"Right"` |
| `Icon` | none | Icon name |
| `Collapsible` | `true` | Click the header to collapse |
| `Collapsed` | `false` | Start collapsed |
| `Draggable` | `true` | Hold the header to move the block |
| `PopOut` | `true` | Adds "Pop out into a window" to the header `...` menu |
| `Menu` | none | `function(menu)` with extra header menu entries |

| Method | Description |
|---|---|
| `Section:SetName(text)` / `SetVisible(bool)` | |
| `Section:SetCollapsed(bool, instant?)` / `IsCollapsed()` | |
| `Section:AddMenu(fn?)` -> menu | Header `...` menu |
| `Section:PopOut(position?, size?)` -> Panel | Move into its own window |
| `Section:Dock()` | Return to where it was created |
| `Section:IsPoppedOut()` -> bool | |
| `Section:MoveTo(host, side, index?)` | `host` is a Tab or a Panel |
| `Section:GetPosition()` | `host, side, index` (nil while being dragged) |
| `Section:Destroy()` | Remove the block and its elements |

## Common element methods

| Method | Description |
|---|---|
| `:Get()` | Current value |
| `:Set(value, silent?)` | New value. `silent = true` skips callbacks |
| `:OnChanged(fn)` -> element | Extra listener |
| `:SetCallback(fn)` | Replace the callback |
| `:SetName(text)` / `:SetTooltip(text?)` | |
| `:SetVisible(bool)` | |
| `:SetEnabled(bool)` / `:IsEnabled()` | Lock for the user (`:Set` from code still works). No effect on Label, Paragraph, ProgressBar |
| `:Reset()` | Default value |
| `:Destroy()` | Remove the element and its flag |
| `:AddMenu(fn?)` -> menu | [`...` menu](#-menus) |
| `:AttachCode({ Code, Editable?, Button? })` | [Attach code](#code-and-editor) |
| `:GetCode()` / `:SetCode(source)` -> ok, error | |
| `:RunCode()` -> ok, error | Run the attached code with the current value |
| `:IsCodeEditable()` / `:SetCodeEditable(bool)` | |
| `:OpenCode()` -> editor | Open the code window |

Options shared by interactive elements: `Name`, `Flag`, `Tooltip`, `Callback`, `Menu`, `Code`, `CodeEditable`, `CodeButton`.

## Elements

### Toggle
```lua
local t = Section:AddToggle({ Name = "Music", Default = false, Flag = "music", Callback = function(on) end })
t:Toggle()
t:AddColorPicker({ Default = Color3.new(1, 1, 1), Flag = "musicColor" })
t:AddKeybind({ Default = Enum.KeyCode.M, Mode = "Toggle", Flag = "musicKey" })
```

### Slider
Options: `Min` (0), `Max` (100), `Step` (1), `Default`, `Suffix`. Callback: `number`.
Methods: `:SetRange(min, max)`, `:GetRange()`. Click the number to type a value.

### Dropdown
Options: `Options`, `Default`, `Multi`. Callback: `string / nil`, or a list with `Multi`.
Methods: `:SetOptions(list)`, `:AddOption(name)`, `:RemoveOption(name)`, `:GetOptions()`, `:Open()`, `:Close()`.

### ColorPicker
Options: `Default`, `Alpha` (1 = opaque). Callback: `Color3, alpha`.
Methods: `:Set(color?, alpha?, silent?)`, `:GetAlpha()`, `:GetHex()`, `:SetHex(hex, silent?)`, `:Open()`, `:Close()`.

### Keybind
Options: `Default` (KeyCode, MouseButton2/3 or nil), `Mode`, `OnChanged(key)`.

| Mode | Callback |
|---|---|
| `Toggle` | alternates `true` / `false` |
| `Hold` | `true` on press, `false` on release |
| `Press` | `true` on every press |

Methods: `:SetMode(mode)`, `:GetState()`, `:GetKeyName()`. Backspace or Escape clears the key.

### Textbox
Options: `Default`, `Placeholder`, `Numeric`. Callback runs when focus is lost.
Methods: `:Focus()`, `:SetPlaceholder(text)`.

### Button
Options: `Icon`. Method: `:Fire()`.

### ProgressBar
```lua
local p = Section:AddProgressBar({ Name = "Loading", Max = 100, Default = 0, Suffix = "%" })
p:Set(75)
```

### CodeEditor
```lua
local editor = Section:AddCodeEditor({
    Name = "script.lua", Height = 220, Code = "print(1)",
    Editable = true, Runnable = true,
    Callback = function(source) end, -- runs on Apply and Run
})
editor:Set("print(2)")
editor:SetEditable(false)
editor:Run()
```

### Label, Paragraph, Divider
```lua
local l = Section:AddLabel("Text")
local p = Section:AddParagraph({ Title = "Title", Text = "Description" })
Section:AddDivider()
```

## "..." menus

A menu behaves like a section: every `Add...` method works inside it, including dropdowns and color pickers.

```lua
Section:AddToggle({
    Name = "Music",
    Menu = function(menu)
        menu:AddSlider({ Name = "Volume", Flag = "menuVolume" })
    end,
})

local menu = button:AddMenu()
menu:AddButton({ Name = "Reset", Callback = function() end })
menu:Open()
menu:Close()
```

Works on toggles, buttons, sliders, dropdowns, textboxes, progress bars, code editors,
and on color picker and keybind rows. Block headers use `Section:AddMenu`.

## Floating windows

```lua
local panel = Window:CreatePanel({
    Title = "Tools",
    Icon = "wrench",
    Size = Vector2.new(320, 300),
    Position = Vector2.new(100, 120), -- pixels, optional
    MinSize = Vector2.new(240, 160),
    Columns = 1,        -- 1, 2, or 0 for an empty window (content goes into panel.Content)
    Resizable = true,
    Closable = true,
    Pinned = false,     -- true: stays visible while the main menu is hidden
    Open = true,
})
local section = panel:AddSection({ Name = "Quick", Side = "Left" })
section:AddToggle({ Name = "Night mode" })
```

| Method | Description |
|---|---|
| `panel:AddSection(options)` / `GetSection(name)` | Blocks, same as in a tab |
| `panel:SetOpen(bool)` / `Toggle()` / `IsOpen()` | |
| `panel:SetPinned(bool)` | |
| `panel:SetTitle(text)` | |
| `panel:SetPosition(vector2)` | Pixels |
| `panel:SetSize(vector2)` / `GetSize()` | |
| `panel:Focus()` | Bring to front |
| `panel:Destroy()` | Remove. Blocks that came from a tab go back |

Drag the header to move it, drag the bottom right corner to resize it.
The close button hides a window you created. For a popped-out block it returns the block to its tab.

## Code and editor

Any element can carry Luau source. The developer decides what the user may do with it:

| Setting | Result |
|---|---|
| `Code = src, CodeEditable = true` | "Edit code" in the `...` menu: edit, Apply, Run, Reset |
| `Code = src` | "View code": read-only |
| `Code = src, CodeButton = false` | Runs, but there is no menu entry |
| no `Code` | A normal element |

```lua
Section:AddToggle({
    Name = "Night",
    Code = [[
local enabled, element, Lumen = ...
game:GetService("Lighting").ClockTime = enabled and 0 or 14
]],
    CodeEditable = true,
})
```

The code receives `value, element, Library` and runs on every change, after `Callback`.
`print`, `warn` and errors also show in the editor output.

```lua
local editor = Window:CreateEditor({
    Title = "scratch.lua",
    Code = 'print("hi")',
    Editable = true,
    Size = Vector2.new(520, 400),
    OnApply = function(source) return true end,         -- optional: return false, "reason"
    OnRun = function(source, log) log("print", "ok") end, -- optional
})
editor:GetCode()
editor:SetCode("print(2)")
editor:SetEditable(false)
editor:Apply()
editor:Run()
editor:Log("info", "message") -- print, info, warn, error
editor:ClearOutput()
editor.Panel:SetOpen(false)
```

Notes:
- Running code needs `loadstring`. Without it the editor still shows code and reports that it cannot run it.
- Edited code is **never saved to or loaded from configs**, so a shared config cannot run scripts.
- `CodeEditable` controls the interface only. It is not a security boundary.
- Highlighting turns off above 12000 characters.

Colors are in `Lumen.SyntaxColors`: `keyword`, `string`, `number`, `comment`, `builtin`, `call`, `constant`, `property`, `operator`.

## Moving blocks and layout

Hold a block header for a quarter of a second, drag, release. A placeholder shows where the block will land:
above or below other blocks, in the other column, or inside a floating window. The remaining blocks move up.

Layout is part of `GetConfig()`. Blocks are identified by tab and block name, so keep names unique and stable.

## Notifications

```lua
local note = Lumen:Notify({ Title = "Loading", Text = "Please wait", Type = "Info", Duration = 5 })
note:SetTitle("Done")
note:SetText("File received")
note:Restart(3)
note:Dismiss()
```
Types: `Info`, `Success`, `Warning`, `Error`. Optional `Icon`.

## Configs and flags

Elements with a `Flag` appear in `Lumen.Flags` and in the config. Flags must be unique.
Treat `Lumen.Flags` as read-only and use `Lumen:SetFlag`.
The settings tab uses `_theme`, `_accent`, `_animation`, `_menuKey`, `_snow`, `_snowCount`, `_snowSpeed`,
`_snowWind`, `_snowColor`, `_snowId`, `_snowStyle`, `_snowMouse`, `_snowIdle`, `_snowMove`.

## Themes and icons

Calm themes: `Graphite` (default), `Nord`, `Slate`, `Sage`, `Sand`, `Rose`, `Mono`.
Brighter themes: `Sakura`, `Ocean`, `Mint`, `Amber`.
Theme keys: `Accent`, `Background`, `Surface`, `Element`, `ElementHover`, `Stroke`, `Text`, `SubText`.

```lua
Lumen:SetThemePreset("Nord")
Lumen:SetTheme({ Background = Color3.fromRGB(14, 14, 16) })

Lumen.Themes.Custom = table.clone(Lumen.Themes.Graphite) -- add before AddSettingsTab
Lumen.Themes.Custom.Accent = Color3.fromRGB(170, 140, 120)

Lumen:AddIcon("logo", 1234567890)
```

Built-in icon names: `print(table.concat(Lumen:GetIcons(), ", "))`.

## Animations

| Style | Open | Close |
|---|---|---|
| `Unfold` | A line widens, the window unfolds from the center | Folds into a line |
| `Slide` | Slides up | Slides down |
| `Zoom` | Grows with a bounce | Shrinks |

## Snow

| Option | Default | Description |
|---|---|---|
| `Enabled` | `true` | |
| `Style` | `"Gradient"` | `"Gradient"`, `"Square"`, `"Custom"` |
| `Image` | none | Number, `"123"` or `rbxassetid://123`. Switches to `Custom` |
| `Count` | `80` | 0..300 |
| `Speed` | `1` | Fall speed |
| `Wind` | `0.3` | Positive: to the right |
| `MinSize` / `MaxSize` | `6` / `22` | Pixels |
| `Opacity` | `0.9` | 0..1 |
| `Color` | white | |
| `MouseReactive` | `true` | Speed follows the cursor |
| `IdleSpeed` | `0.15` | Slow motion while the cursor is still |
| `MoveSpeed` | `2.5` | While the cursor moves fast |

```lua
Window:SetSnowOptions({ Style = "Square" })
Window:SetSnowImage(8119252523)
```
