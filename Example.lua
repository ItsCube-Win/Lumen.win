
-- Lumen UI example
local URL = "https://raw.githubusercontent.com/ItsCube-Win/Lumen.win/refs/heads/main/Src/Lumen.win"

local Lumen = loadstring(game:HttpGet(URL))()

local Window = Lumen:CreateWindow({
	Title = "Lumen",
	SubTitle = "demo",
	Hub = "Lumen Demo", -- configs live in workspace/Lumen.win/Lumen Demo/
	Icon = "sparkles",
	Size = Vector2.new(633, 766), -- default size
	Resizable = true, -- drag the right corners
	MinSize = Vector2.new(500, 320),
	ToggleKey = Enum.KeyCode.RightShift,
	Footer = "RightShift to hide the menu",
	Theme = "Graphite", -- Graphite, Nord, Slate, Sage, Sand, Rose, Mono, Sakura, Ocean, Mint, Amber
	Animation = "Unfold", -- Unfold, Slide, Zoom
	TabAlignment = "Center", -- Left, Center, Right, Fill
	Backdrop = true, -- dim the background
	Blur = true, -- blur the background
	AutoLoad = true, -- load the config selected in Settings > Configs
	-- Config = "legit", -- or force one config by name
	-- AutoSave = true, -- save changes to the current config automatically
	OpenButton = {
		Position = "TopRight", -- Top, TopLeft, TopRight, Left, Right, Bottom, BottomLeft, BottomRight, UDim2 or Vector2
		Shape = "Pill", -- Circle, Pill, Rounded, Square
		Icon = "sparkles", -- or Image = assetId / URL
		Text = "{fps} FPS", -- templates: {fps} {ping} {time} {date} {memory} {players} {name} {executor}
		Info = { "Ping: {ping} ms", "Time: {time}", "Executor: {executor}" },
		InfoMode = "Hover", -- Hover, Always, Never
		ShowWhen = "Hidden", -- Hidden (menu closed), Always, Never
		Draggable = true,
	},
	Snow = {
		Style = "Gradient", -- Gradient, Square, Custom (use Image = assetId)
		Count = 80,
		Speed = 1,
		Wind = 0.3,
		MouseReactive = true, -- slow motion while the cursor is still
		IdleSpeed = 0.15,
		MoveSpeed = 2.5,
	},
})

---------------------------------------------------------------- Main
local Main = Window:AddTab({ Name = "Main", Icon = "home" })
local General = Main:AddSection({ Name = "Elements", Icon = "layout-grid", Side = "Left" })

local music = General:AddToggle({
	Name = "Music",
	Flag = "music",
	Default = true,
	Tooltip = "This tooltip shows on hover",
	Callback = function(on)
		print("Music:", on)
	end,
})
music:AddKeybind({ Default = Enum.KeyCode.M, Mode = "Toggle", Flag = "musicKey" })

General:AddSlider({
	Name = "Volume",
	Flag = "volume",
	Min = 0,
	Max = 100,
	Default = 60,
	Step = 1,
	Suffix = "%",
	Callback = function(value)
		print("Volume:", value)
	end,
})

General:AddDropdown({
	Name = "Quality",
	Flag = "quality",
	Options = { "Low", "Medium", "High", "Ultra" },
	Default = "High",
	Callback = print,
})

General:AddDropdown({
	Name = "HUD elements",
	Flag = "hud",
	Multi = true,
	Options = { "Minimap", "Chat", "Quests", "Inventory" },
	Default = { "Minimap", "Chat" },
	Callback = function(list)
		print(table.concat(list, ", "))
	end,
})

General:AddTextbox({
	Name = "Menu nickname",
	Placeholder = "type something",
	Flag = "nickname",
	Callback = print,
})

local Colors = Main:AddSection({ Name = "Colors", Icon = "palette", Side = "Right" })

Colors:AddColorPicker({
	Name = "Ambient color",
	Flag = "ambient",
	Default = Color3.fromRGB(120, 140, 255),
	Alpha = 1,
	Callback = function(color)
		game:GetService("Lighting").Ambient = color
	end,
})

local tint = Colors:AddToggle({ Name = "HUD tint", Flag = "tint" })
tint:AddColorPicker({ Default = Color3.fromRGB(90, 220, 160), Alpha = 0.6, Flag = "tintColor" })

local Actions = Main:AddSection({ Name = "Actions", Icon = "zap", Side = "Right" })

Actions:AddButton({
	Name = "Show notification",
	Icon = "bell",
	Callback = function()
		Lumen:Notify({ Title = "Done", Text = "Everything works!", Type = "Success", Duration = 4 })
	end,
})

Actions:AddKeybind({
	Name = "Quick action",
	Default = Enum.KeyCode.G,
	Mode = "Press",
	Callback = function()
		Lumen:Notify({ Title = "Keybind", Text = "The bind was pressed" })
	end,
})

Actions:AddDivider()
Actions:AddParagraph({ Title = "About", Text = "Drag the header to move the window." })

local Extra = Main:AddSection({ Name = "Extra", Icon = "wrench", Side = "Left", Collapsed = true })

local progress = Extra:AddProgressBar({ Name = "Progress", Default = 25, Suffix = "%" })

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
	Name = "Unlock the slider",
	Callback = function(on)
		locked:SetEnabled(on)
	end,
})

Extra:AddButton({
	Name = "Open dialog",
	Icon = "info",
	Callback = function()
		Window:Dialog({
			Title = "Reset settings?",
			Text = "Every element with a Flag returns to its default value.",
			Buttons = {
				{ Text = "Cancel" },
				{
					Text = "Reset",
					Primary = true,
					Callback = function()
						Lumen:ResetConfig()
					end,
				},
			},
		})
	end,
})

Lumen:OnFlagChanged(function(flag, value)
	print("Changed:", flag, value)
end)

---------------------------------------------------------------- "..." menus
music:AddMenu(function(menu)
	menu:AddSlider({ Name = "Fade time", Min = 0, Max = 5, Default = 1, Step = 0.5, Suffix = "s", Flag = "fade" })
	menu:AddDropdown({ Name = "Playlist", Options = { "Calm", "Focus", "Night" }, Default = "Calm", Flag = "playlist" })
end)

---------------------------------------------------------------- Code (mini studio)
local Studio = Window:AddTab({ Name = "Studio", Icon = "code" })
local Scripts = Studio:AddSection({ Name = "Toggles with code", Icon = "file-code", Side = "Left" })

-- the user can edit this code: "..." > Edit code
Scripts:AddToggle({
	Name = "Editable toggle",
	Flag = "editable",
	Code = [[
local enabled = ...

if enabled then
    print("Toggle is ON")
else
    print("Toggle is OFF")
end
]],
	CodeEditable = true, -- the developer decides
})

-- the user can only read this code: "..." > View code
Scripts:AddToggle({
	Name = "Read-only toggle",
	Code = [[
local enabled = ...
local lighting = game:GetService("Lighting")
lighting.ClockTime = enabled and 0 or 14
]],
	CodeEditable = false,
})

Scripts:AddButton({
	Name = "Open an empty editor",
	Icon = "square-terminal",
	Callback = function()
		Window:CreateEditor({ Title = "scratch.lua", Code = 'print("Hello from Lumen")' })
	end,
})

local Playground = Studio:AddSection({ Name = "Playground", Icon = "terminal", Side = "Right" })
Playground:AddCodeEditor({
	Name = "script.lua",
	Height = 240,
	Code = [[
-- press Run
local total = 0
for i = 1, 10 do
    total += i
end
print("Total:", total)
]],
})

---------------------------------------------------------------- Floating windows
local Tools

General:AddButton({
	Name = "Open the tools window",
	Icon = "external-link",
	Callback = function()
		if Tools and not Tools.Destroyed then
			Tools:Toggle()
			return
		end
		Tools = Window:CreatePanel({
			Title = "Tools",
			Icon = "wrench",
			Size = Vector2.new(320, 300),
			Pinned = false, -- true keeps it on screen when the menu is hidden
		})
		local quick = Tools:AddSection({ Name = "Quick settings", Icon = "zap" })
		quick:AddToggle({ Name = "Night mode", Flag = "night" })
		quick:AddSlider({ Name = "Brightness", Min = 0, Max = 10, Default = 2, Flag = "brightness" })
	end,
})

---------------------------------------------------------------- Widgets (stay on screen when the menu is closed)
local Stats = Window:CreateWidget({
	Title = "Stats",
	Icon = "monitor",
	Position = Vector2.new(16, 16), -- pixels
	Size = Vector2.new(220, 120),
	AutoSize = true, -- the height follows the content
})
local StatsBlock = Stats:AddSection({ Name = "Live", Header = false })
StatsBlock:AddStat({ Text = "{fps} FPS   {ping} ms" })
StatsBlock:AddStat({ Text = "{name} on {executor}" })
Lumen:RegisterStat("coins", function()
	return 1234 -- anything you like: {coins}
end)
StatsBlock:AddStat({ Text = "Coins: {coins}", Interval = 1 })

local Picture = Window:CreateWidget({ Title = "Picture", Icon = "camera", Position = Vector2.new(16, 190), Size = Vector2.new(220, 200) })
Picture:AddSection({ Name = "Image", Header = false }):AddImage({
	Image = 8119252523, -- asset id; a https:// link also works when the executor has writefile and getcustomasset
	Height = 120,
	Caption = "Any picture",
})

-- a list of every keybind that was created; "-" collapses it without moving it
local Binds = Window:CreateKeybindList({ Title = "Keybinds", Position = Vector2.new(16, 420), OnlyActive = false })

Actions:AddButton({
	Name = "Show / hide keybinds",
	Icon = "keyboard",
	Callback = function()
		Binds:Toggle()
	end,
})

---------------------------------------------------------------- Open button
Extra:AddButton({
	Name = "Open button: circle",
	Callback = function()
		-- change it any time; Set merges with the current look
		Window:SetOpenButton({ Shape = "Circle", Text = "", Position = "Bottom", InfoMode = "Always", Info = function()
			return "FPS: " .. Lumen:GetStat("fps")
		end })
	end,
})

---------------------------------------------------------------- Settings (theme, windows, snow, configs)
Window:AddSettingsTab()

Lumen.OnUnload = function()
	print("Interface unloaded")
end

Lumen:Notify({ Title = "Lumen", Text = "Interface loaded", Type = "Info" })
