local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local UiNotificaion = require(ReplicatedStorage.UI.Notification.TextNotification)
local SpaceController = require(ReplicatedStorage.Controllers.SpaceController)

-- botar aq
local LuckyBlockPresets = ReplicatedStorage.Assets.UI.LuckyShop
local LuckyBlockButton: TextButton = LuckyBlockPresets.Button

local EquipEvent = ReplicatedStorage.Events.EquipLuckyBlock
local BuyEvent = ReplicatedStorage.Events.BuyLuckyBlock
local DataUpdated: BindableEvent = ReplicatedStorage.Events.Profile.UpdateInfo

local PlayerGui = Player:WaitForChild("PlayerGui")


local LuckyShop = {}

LuckyShop.Configurations = {
    {
        Name = "Set the size of the box",
        Placeholder = "number (odd numbers only)",
        Callback = function(Value, Setting)
            if Value % 2 == 0 then 
                Value += 1
            end
            SpaceController.Size = Value
            Setting.TextBox.Text = Value
            SpaceController.Generate()
        end
    
    },
    {
        Name = "Space beetwen dots",
        Placeholder = "number",
        Callback = function(Value, Setting)
            SpaceController.SpaceBetween = math.floor(Value)
            SpaceController.Generate()
        end
    }
}

local SettingsUI = script.SettingsUI
local OpenButton = PlayerGui:WaitForChild("Screen"):WaitForChild("SettingsButton")
local DimensionButton = PlayerGui:WaitForChild("Screen"):WaitForChild("DimensionButton")

local PlayerSettings = SettingsUI:Clone()
local Scroll = PlayerSettings.Main.Scroll
local StringItem = Scroll.StringItem

local function CreateUiSetting(Name, Placeholder, Callback)
    local NewSetting = StringItem:Clone()
    NewSetting.tittle.Text = Name
    NewSetting.Parent = Scroll
    NewSetting.Visible = true

    local TextBox = NewSetting.TextBox
    TextBox.PlaceholderText  = Placeholder

    TextBox.FocusLost:Connect(function(enterPressed)
        Callback(TextBox.Text, NewSetting)
    end)
end

function LuckyShop.Init()
    PlayerSettings.Parent = PlayerGui

    -- SETS THE LIST UI

    for _, Setting in pairs(LuckyShop.Configurations) do
        CreateUiSetting(Setting.Name, Setting.Placeholder, Setting.Callback)
    end

    -- BUTTTONS

    OpenButton.Activated:Connect(function()
        PlayerSettings.Enabled = not PlayerSettings.Enabled
    end)

    DimensionButton.Activated:Connect(function()
        if SpaceController.Dimension == 2 then
            DimensionButton.Text = "2d"
            SpaceController.Dimension = 3 
        else
            DimensionButton.Text = "3d"
            SpaceController.Dimension = 2
        end
        
        SpaceController.Generate()
    end)

end

return LuckyShop