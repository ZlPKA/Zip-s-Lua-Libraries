local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local HTTPService = game:GetService("HttpService")


local localPlayer = Players.LocalPlayer


local studio = RunService:IsStudio()

local guiFolder = studio and localPlayer.PlayerGui or CoreGui
local generalChannel = TextChatService.TextChannels:WaitForChild("RBXGeneral")


local AdditionalTools = {}


function AdditionalTools.message(text, color)
	local time = os.date("*t")
	print(time.hour)
	print(time.min)
	print(time.sec)
	print(time.day)
	
	local string = tostring("[" .. time.hour .. ":" .. time.min .. ":" .. time.sec .. "] " .. text)
	
	color = color and color:ToHex() or "FFFFFF"
	generalChannel:DisplaySystemMessage("<font face='RobotoMono' color='#" .. color .. "'><b>" .. string .. "</b></font>")
end


function AdditionalTools.createESPFolder(displayText, color)
	local folder = Instance.new("Model", workspace)
	folder.Name = HTTPService:GenerateGUID()

	local highlight = Instance.new("Highlight", folder)
	highlight.OutlineTransparency = 1
	highlight.FillColor = color

	folder.AncestryChanged:Once(function()
		local old_folder = folder
		
		folder = AdditionalTools.createESPFolder(color)
		
		for _, object in old_folder:GetChildren() do
			if object:IsA("Highlight") then
				continue
			end

			object.Parent = folder
		end
	end)
	
	folder.ChildAdded:Connect(function(object)
		local attachPart = object.PrimaryPart or object
		
		AdditionalTools.addMarker(attachPart, displayText, color)
	end)
	
	return folder
end


function AdditionalTools.addMarker(object, text, color)
	color = color or Color3.fromRGB(255, 255, 255)
	
	local gui = Instance.new("BillboardGui", guiFolder)
	gui.Size = UDim2.new(0, 275, 0, 25)
	gui.AlwaysOnTop = true
	gui.Adornee = object
	
	local textLabel = Instance.new("TextLabel", gui)
	textLabel.Size = UDim2.new(1, 0, 1, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.TextScaled = true
	textLabel.RichText = true
	textLabel.TextColor3 = color
	textLabel.TextStrokeTransparency = 0.5
	textLabel.Font = Enum.Font.RobotoMono
	textLabel.Text = text
	
	local functions = {}
	
	function functions:remove()
		gui:Destroy()
	end
	
	return functions
end


return AdditionalTools
