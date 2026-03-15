local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ================= SAVE SYSTEM =================

local SAVE_FILE = "NameHub_Save.json"

local savedData = {
	Text = "",
	Toggle = false
}

if isfile and isfile(SAVE_FILE) then
	local success, data = pcall(function()
		return HttpService:JSONDecode(readfile(SAVE_FILE))
	end)
	if success and data then
		savedData = data
	end
end

local function saveDataToFile()
	if writefile then
		writefile(SAVE_FILE, HttpService:JSONEncode(savedData))
	end
end

-- ================= HIDE NAME =================

local function hideName(name)
	local visibleLength = math.max(3, math.floor(#name * 0.5))
	local hiddenPart = string.rep("*", #name - visibleLength)
	return string.sub(name, 1, visibleLength) .. hiddenPart
end

-- ================= GUI =================

local nameHub = Instance.new("ScreenGui")
nameHub.Name = "NameHub"
nameHub.ResetOnSpawn = false
nameHub.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Parent = nameHub
mainFrame.Size = UDim2.new(0.25, 0, 0.14, 0)
mainFrame.Position = UDim2.new(0.375, 0, 0.05, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BackgroundTransparency = 0.15
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true

Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0.15, 0)

-- ================= TAB =================

local tabFrame = Instance.new("Frame", mainFrame)
tabFrame.Size = UDim2.new(1, 0, 0.25, 0)
tabFrame.BackgroundTransparency = 1

local function createTab(text, pos)
	local btn = Instance.new("TextButton", tabFrame)
	btn.Size = UDim2.new(0.33, 0, 1, 0)
	btn.Position = UDim2.new(pos, 0, 0, 0)
	btn.Text = text
	btn.BackgroundTransparency = 1
	btn.TextColor3 = Color3.new(1,1,1)
	btn.TextScaled = true
	btn.Font = Enum.Font.GothamBold
	return btn
end

local noteTab = createTab("📌 Note", 0)
local statusTab = createTab("📊 Status", 0.33)
local settingTab = createTab("⚙ Setting", 0.66)

-- ================= PAGES =================

local function createPage()
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, 0, 0.75, 0)
	frame.Position = UDim2.new(0, 0, 0.25, 0)
	frame.BackgroundTransparency = 1
	frame.Parent = mainFrame
	return frame
end

local notePage = createPage()
local statusPage = createPage()
local settingPage = createPage()

statusPage.Visible = false
settingPage.Visible = false

-- ================= NOTE PAGE =================

local nameLabel = Instance.new("TextLabel", notePage)
nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
nameLabel.BackgroundTransparency = 1
nameLabel.TextColor3 = Color3.new(1,1,1)
nameLabel.TextScaled = true
nameLabel.Font = Enum.Font.GothamBold
nameLabel.Text = "👤 Tên : " .. hideName(player.Name)

local jobBox = Instance.new("TextBox", notePage)
jobBox.Size = UDim2.new(0.9, 0, 0.4, 0)
jobBox.Position = UDim2.new(0.05, 0, 0.55, 0)
jobBox.BackgroundTransparency = 1
jobBox.TextColor3 = Color3.new(1,1,1)
jobBox.TextScaled = true
jobBox.Font = Enum.Font.GothamBold
jobBox.ClearTextOnFocus = false
jobBox.TextWrapped = true

-- LOAD TEXT
jobBox.Text = savedData.Text or ""

-- AUTO SAVE TEXT
jobBox:GetPropertyChangedSignal("Text"):Connect(function()
	savedData.Text = jobBox.Text
	saveDataToFile()
end)

-- ================= STATUS PAGE =================

local playerCountLabel = Instance.new("TextLabel", statusPage)
playerCountLabel.Size = UDim2.new(1, 0, 1, 0)
playerCountLabel.BackgroundTransparency = 1
playerCountLabel.TextColor3 = Color3.fromRGB(0, 255, 170)
playerCountLabel.TextScaled = true
playerCountLabel.Font = Enum.Font.GothamBold

local function updatePlayerCount()
	playerCountLabel.Text = "👥 Players in server: " .. #Players:GetPlayers()
end

Players.PlayerAdded:Connect(updatePlayerCount)
Players.PlayerRemoving:Connect(updatePlayerCount)
updatePlayerCount()

-- ================= TAB SWITCH =================

noteTab.MouseButton1Click:Connect(function()
	notePage.Visible = true
	statusPage.Visible = false
	settingPage.Visible = false
end)

statusTab.MouseButton1Click:Connect(function()
	notePage.Visible = false
	statusPage.Visible = true
	settingPage.Visible = false
end)

settingTab.MouseButton1Click:Connect(function()
	notePage.Visible = false
	statusPage.Visible = false
	settingPage.Visible = true
end)
