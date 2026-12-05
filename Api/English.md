<p align="center">
  <a href="API.md"><img alt="English" src="https://img.shields.io/badge/English-blue?style=flat-square"></a>
  <a href="API.ru.md"><img alt="Русский" src="https://img.shields.io/badge/Русский-red?style=flat-square"></a>
  <a href="API.es.md"><img alt="Español" src="https://img.shields.io/badge/Español-yellow?style=flat-square"></a>
  <a href="API.pt-BR.md"><img alt="Português" src="https://img.shields.io/badge/Português%20(BR)-green?style=flat-square"></a>
</p>

# Lumen UI 2.2 — API Reference

- [Loading](#loading)
- [Library](#library)
- [Window](#window)
- [Tab](#tab)
- [Section](#section)
- [Common element methods](#common-element-methods)
- [Elements](#elements)
- [Notifications](#notifications)
- [Configs and flags](#configs-and-flags)
- [Themes and icons](#themes-and-icons)
- [Animations](#animations)
- [Snow](#snow)

## Loading

```lua
local URL = "https://raw.githubusercontent.com/ItsCube-Win/Assets/refs/heads/main/Library/Lumen.gg"
local Lumen = loadstring(game:HttpGet(URL))()
Hierarchy: Library → Window → Tab → Section → Element.
Only one window exists at a time: calling CreateWindow again removes the old one.
Callbacks run on a separate thread; errors inside them are printed via warn and do not break the menu.

Library
Lumen:CreateWindow(options) → Window
Field	Type	Default	Description
Title	string	"Lumen"	Window title
SubTitle	string	""	Subtitle next to the title
Icon	string	"sparkles"	Icon name or rbxassetid://
Footer	string	"Lumen UI"	Footer text
Size	Vector2	640, 460	Window size. Shrinks on small screens
Resizable	bool	true	Allow resizing by dragging the top-right or bottom-right corner
MinSize	Vector2	500, 320	Minimum size (must not exceed Size)
MaxSize	Vector2	—	Maximum size. The window cannot be dragged past the screen edge with the mouse
ToggleKey	Enum.KeyCode	RightShift	Open / close key
Theme	string	—	Preset theme name
Accent	Color3	from theme	Accent color
Animation	string	"Unfold"	Unfold, Slide, Zoom
Backdrop	bool	true	Dim the background
Blur	bool	true	Blur (BlurEffect in Lighting)
Snow	bool / table	enabled	false disables; a table configures snow parameters
Methods
Method	Returns	Description
Lumen:Notify(options)	handle	Show a notification
Lumen:GetElement(flag)	Element / nil	Element by Flag
Lumen:SetFlag(flag, value, silent?)	bool	Set a value by Flag
Lumen:OnFlagChanged(fn(flag, value))	unsubscribe function	Listen to all flag changes
Lumen:GetConfig()	string	Config as JSON
Lumen:LoadConfig(json)	bool	Apply a config
Lumen:ResetConfig()	—	Reset values to defaults
Lumen:SetTheme(table)	—	Override part of the theme colors
Lumen:SetThemePreset(name)	bool	Apply a preset theme
Lumen:SetAccent(color)	—	Change the accent color
Lumen:AddIcon(name, assetId, rectOffset?, rectSize?)	—	Register a custom icon
Lumen:GetIcons()	{string}	List of icon names
Lumen:Unload(instant?)	—	Remove the UI. Without true the close animation plays
Fields: Lumen.Flags, Lumen.Theme, Lumen.Themes, Lumen.Window, Lumen.Version.
Lumen.OnUnload = function() end is called after removal.

Window
Method	Description
Window:AddTab({ Name, Icon? }) → Tab	New tab
Window:AddSettingsTab() → Tab	Ready-made settings: theme, accent, animation, key, snow, config, unload
Window:GetTab(name) → Tab / nil	Find a tab
Window:SetSize(vector2, instant?) / GetSize()	Window size. The top-left corner stays in place
Window:SetResizable(bool)	Allow or disallow mouse resizing
Window:OnResized(fn(size))	Resize event (fires continuously while dragging)
Window:SetSnow(bool) / IsSnowEnabled()	Enable or disable snow
Window:SetSnowOptions(table) / GetSnowOptions()	Snow parameters
Window:SelectTab(tab)	Open a tab
Window:Toggle()	Show or hide
Window:SetOpen(bool, onHidden?)	onHidden fires after the close animation
Window:IsOpen() → bool	
Window:OnOpenChanged(fn(isOpen))	Open / close event
Window:SetMinimized(bool)	Collapse to the header (ignored during animation). Corner grips are hidden when minimized
Window:SetAnimation(name)	Unfold, Slide, Zoom
Window:SetTitle(text) / SetSubTitle(text) / SetFooter(text)	Texts
Window:SetToggleKey(keyCode)	Menu key. If a settings tab exists, prefer Lumen:SetFlag("_menuKey", keyCode)
Window:SetPosition(udim2)	Position of the top center of the window
Window:Center()	Move back to center
Window:Dialog(options) → close()	Modal dialog
Field Window.Mount: "CoreGui" or "PlayerGui".

lua
local close = Window:Dialog({
    Title = "Are you sure?",
    Text = "This action cannot be undone.",
    Buttons = {
        { Text = "Cancel" },
        { Text = "Yes", Primary = true, Callback = function() print("yes") end },
    },
})
Tab
Method	Description
Tab:AddSection(options) → Section	New section
Tab:GetSection(name) → Section / nil	
Tab:Select()	Open the tab
Tab:SetName(text)	
Tab:SetVisible(bool)	Hide the tab button
Section options:

Field	Default	Description
Name	required	Header
Side	"Left"	"Left" or "Right"
Icon	—	Icon
Collapsible	true	Can be collapsed by clicking the header
Collapsed	false	Collapsed on creation
Section
Methods: SetName(text), SetVisible(bool), SetCollapsed(bool, instant?), IsCollapsed()
and the Add... methods from the Elements section.

Common element methods
Method	Description
:Get()	Current value
:Set(value, silent?)	Set a new value. silent = true skips the callback
:OnChanged(fn) → element	Additional listener
:SetCallback(fn)	Replace the callback
:SetName(text)	Rename (toggles inside a toggle have no name)
:SetTooltip(text?)	Tooltip; nil removes it
:SetVisible(bool)	Show or hide
:SetEnabled(bool) / :IsEnabled()	Disable (no effect on Label, Paragraph, ProgressBar)
:Reset()	Reset to the default value
:Destroy()	Remove the element and its Flag
Fields: Type, Name, Flag, Value, Default, Enabled, Instance.
Disabling only blocks user input: :Set() from code still works on a disabled element.

Options Name, Flag, Tooltip, Callback are the same for all interactive elements.

Elements
Toggle
lua
local t = Section:AddToggle({ Name = "Music", Default = false, Flag = "music", Callback = function(on) end })
t:Toggle()
local picker = t:AddColorPicker({ Default = Color3.new(1, 1, 1), Flag = "musicColor" })
local bind = t:AddKeybind({ Default = Enum.KeyCode.M, Mode = "Toggle", Flag = "musicKey" })
Callback: bool. An attached keybind toggles the toggle itself.

Slider
Options: Min (0), Max (100), Step (1), Default (= Min), Suffix. Callback: number.

lua
s:SetRange(0, 500)
local min, max = s:GetRange()
The value can be typed in manually by clicking the number.

Dropdown
Options: Options {string}, Default, Multi (false). Callback: string / nil, or a list when Multi is on.

Method	Description
:SetOptions(list)	Replace the options
:AddOption(name) / :RemoveOption(name)	Add or remove an option (callback is not fired)
:GetOptions()	Copy of the list
:Open() / :Close()	Expand or collapse
ColorPicker
Options: Default (accent), Alpha (1 = opaque). Callback: Color3, alpha.

Method	Description
:Set(color?, alpha?, silent?)	Color and/or opacity
:GetAlpha()	0..1
:GetHex()	"#RRGGBB"
:SetHex(hex, silent?)	false if the string is invalid
:Open() / :Close()	
Keybind
Options: Default (KeyCode, MouseButton2/3 or nil), Mode, OnChanged(key).

Mode	Callback
Toggle (default)	true / false alternately
Hold	true on press, false on release
Press	true on every press
Methods: :SetMode(mode), :GetState(), :GetKeyName().
:Set(key) calls OnChanged and :OnChanged listeners, not Callback.
In the menu: Backspace or Escape clears the key, left click cancels selection.

Textbox
Options: Default, Placeholder, Numeric. Callback: string, fired on focus loss.
Methods: :Focus(), :SetPlaceholder(text).

Button
Options: Icon. Callback without arguments. Method: :Fire().

ProgressBar
lua
local p = Section:AddProgressBar({ Name = "Loading", Max = 100, Default = 0, Suffix = "%" })
p:Set(75)
Not saved to config.

Label, Paragraph, Divider
lua
local l = Section:AddLabel("Text")
local p = Section:AddParagraph({ Title = "Header", Text = "Description" })
l:Set("New text")
p:Set("New description")
Section:AddDivider() -- returns a Frame
Notifications
lua
local note = Lumen:Notify({
    Title = "Loading",
    Text = "Please wait...",
    Type = "Info",      -- Info, Success, Warning, Error
    Icon = "download",  -- optional
    Duration = 5,
})
note:SetTitle("Done")
note:SetText("File received")
note:Restart(3)   -- restart the timer
note:Dismiss()    -- dismiss immediately
Clicking a notification dismisses it.

Configs and flags
An element with a Flag is stored in Lumen.Flags and in the config. Flag names must be unique.
Lumen.Flags is read-only: to change a value use Lumen:SetFlag.
The names _theme, _accent, _animation, _menuKey, _snow, _snowCount, _snowSpeed, _snowWind, _snowColor are reserved by the settings tab.

lua
local json = Lumen:GetConfig()
Lumen:LoadConfig(json)

local unsubscribe = Lumen:OnFlagChanged(function(flag, value) print(flag, value) end)
unsubscribe()
Themes and icons
Preset themes: Sakura, Ocean, Mint, Amber, Mono.
Theme keys: Accent, Background, Surface, Element, ElementHover, Stroke, Text, SubText.

lua
Lumen:SetThemePreset("Ocean")
Lumen:SetTheme({ Background = Color3.fromRGB(8, 8, 8) })

Lumen.Themes.Cherry = table.clone(Lumen.Themes.Sakura) -- custom theme, add before AddSettingsTab
Lumen.Themes.Cherry.Accent = Color3.fromRGB(220, 60, 90)

Lumen:AddIcon("logo", 1234567890)                                  -- whole image
Lumen:AddIcon("sprite", 1234567890, Vector2.new(48, 0), 48)        -- part of a sprite sheet
Built-in icons: print(table.concat(Lumen:GetIcons(), ", ")).

Animations
Style	Appearance	Disappearance
Unfold	Line stretches horizontally, window unfolds from the center	Folds into a line and collapses
Slide	Slides up from the bottom	Slides back down
Zoom	Scales up with a bounce	Shrinks
In every style, the header, footer, and columns slide in on open; the backdrop and blur fade in.
Tabs, sections, popups, dialogs, notifications, and the round open button have their own animations.

Snow
Snow falls behind the window, fades in when the menu opens, and fades out on close.

Parameter	Default	Description
Enabled	true	Enabled
Count	80	Particle count, 0..300
Speed	1	Fall speed multiplier
Wind	0.3	Wind: positive to the right, negative to the left
MinSize / MaxSize	6 / 22	Snowflake size in pixels
Opacity	0.9	Opacity, 0..1
Color	white	Color
Image	gradient 8119252523	Snowflake image
lua
Window:SetSnowOptions({ Count = 120, Wind = -0.5, Color = Color3.fromRGB(190, 220, 255) })
Window:SetSnow(false)
The default image is loaded via rbxthumb://type=Asset&id=8119252523&w=150&h=150.
If you know the texture ID (Image, not Decal), you can pass Image = "rbxassetid://ID".
On weak hardware, lower Count.
