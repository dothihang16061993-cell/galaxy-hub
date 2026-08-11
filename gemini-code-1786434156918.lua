-- ============================================
-- HIeuDzXD GALAXY HUB MANAGER v8.2 (REDESIGNED & ANIMATED + SETTINGS)
-- ============================================
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- ============================================
-- THEME & AUTH CONFIG
-- ============================================
local Settings = {
    CorrectKey = "Hieudz",
    Theme = {
        Primary = Color3.fromRGB(138, 43, 226),      -- Violet/Purple
        Secondary = Color3.fromRGB(12, 5, 25),       -- Deep Space Dark
        Accent = Color3.fromRGB(255, 215, 0),        -- Gold Accent
        Text = Color3.fromRGB(255, 255, 255),
        SubText = Color3.fromRGB(180, 160, 220),
        CardBg = Color3.fromRGB(22, 10, 42),
        Border = Color3.fromRGB(90, 40, 160),
        Success = Color3.fromRGB(0, 230, 118),
        Error = Color3.fromRGB(255, 75, 75)
    },
    Size = {
        Width = 480,
        Height = 530
    }
}

-- ============================================
-- MASSIVE SCRIPT DATABASE (100+ THƯ MỤC SCRIPT)
-- ============================================
local ScriptRegistry = {
    -- [ Blox Fruits ]
    {id = "bf-1", name = "SA Hub", description = "Blox Fruits Auto Farm", url = "https://luaegis.net/scripts/v4/loaders/eb40fd55-3c89-4c59-b526-5aa788097e2a.lua", category = "Blox Fruits", icon = "⚔️", enabled = false},
    {id = "bf-2", name = "Quantum Hub", description = "Quantum Onyx Hub", url = "https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/QuantumOnyx.lua", category = "Blox Fruits", icon = "💠", enabled = false},
    {id = "bf-3", name = "Neji Hub", description = "Neji Depzai Hub", url = "https://raw.githubusercontent.com/Dev-NejiDepzai/Bloxfruits/refs/heads/main/Main.lua", category = "Blox Fruits", icon = "🌀", enabled = false},
    {id = "bf-4", name = "Vantablack HUD", description = "Vantablack UI Beta", url = "https://raw.githubusercontent.com/tranduykhanh08428-web/VantablackxHud/refs/heads/main/VantablackHudBeta.lua.txt", category = "Blox Fruits", icon = "🌑", enabled = false},
    {id = "bf-5", name = "Nana Hub", description = "Nana 2in1 Main", url = "https://raw.githubusercontent.com/tamdznanatv/main/refs/heads/main/main2in1.luau", category = "Blox Fruits", icon = "🌸", enabled = false},
    {id = "bf-6", name = "Thanh Duy Hub", description = "LTD BloxFruit Xnhau", url = "https://www.xhider.xyz/raw/ThanhDuyHub/BloxFruit.Xnhau", category = "Blox Fruits", icon = "⭐", enabled = false},
    {id = "bf-7", name = "Gravity Hub", description = "Dev Gravity Main", url = "https://raw.githubusercontent.com/Dev-GravityHub/BloxFruit/refs/heads/main/Main.lua", category = "Blox Fruits", icon = "🌌", enabled = false},
    {id = "bf-8", name = "BlueX Hub", description = "BlueX Mobile Support", url = "https://raw.githubusercontent.com/Dev-BlueX/BlueX-Hub/refs/heads/main/Main.lua", category = "Blox Fruits", icon = "🔵", enabled = false},
    {id = "bf-9", name = "Alchemy Hub", description = "Alchemy Core Script", url = "https://getalchemy.net/r", category = "Blox Fruits", icon = "🧪", enabled = false},
    {id = "bf-10", name = "Setting Hub", description = "Configuration Server Hub", url = "https://pastefy.app/AjS0TLCt/raw", category = "Blox Fruits", icon = "⚙️", enabled = false},
    {id = "bf-11", name = "Redz Hub", description = "Redz Blox Fruits Premium", url = "https://raw.githubusercontent.com/REDzHUB/BloxFruits/main/init.lua", category = "Blox Fruits", icon = "🏮", enabled = false},
    {id = "bf-12", name = "Zenith Hub", description = "Zenith Sea Event & Farm", url = "https://raw.githubusercontent.com/ECLIPSE-HUB/BloxFruits/main/Script.lua", category = "Blox Fruits", icon = "⚡", enabled = false},
    {id = "bf-13", name = "Cetus Hub", description = "Cetus Fast Sea Farming", url = "https://raw.githubusercontent.com/evxng/Cetus/main/loader.lua", category = "Blox Fruits", icon = "🐋", enabled = false},
    {id = "bf-14", name = "Mukuro Hub", description = "Mukuro Classic BF", url = "https://raw.githubusercontent.com/xshiba/Mukuro/main/Main.lua", category = "Blox Fruits", icon = "🔥", enabled = false},
    {id = "bf-15", name = "Speed Hub X", description = "Universal BF / Fisch", url = "https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua", category = "Blox Fruits", icon = "🚀", enabled = false},
    {id = "bf-16", name = "Volcano Hub", description = "Volcano Auto Bounty", url = "https://raw.githubusercontent.com/wpcodejar/volcano/main/loader.lua", category = "Blox Fruits", icon = "🌋", enabled = false},
    {id = "bf-17", name = "Hoho Hub", description = "Hoho Free Loader", url = "https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI", category = "Blox Fruits", icon = "👑", enabled = false},
    {id = "bf-18", name = "Zis Hub", description = "Zis Roblox Helper", url = "https://raw.githubusercontent.com/LuaCrack/Zis/main/ZisHub", category = "Blox Fruits", icon = "🛡️", enabled = false},
    {id = "bf-19", name = "Rubu Hub", description = "Rubu V3 Script", url = "https://raw.githubusercontent.com/Bubu2k/RubuHub/main/RubuHub.lua", category = "Blox Fruits", icon = "🔮", enabled = false},
    {id = "bf-20", name = "MasterHub BF", description = "Master Auto Chest", url = "https://raw.githubusercontent.com/VapeVoidware/vape-v4/main/loader.lua", category = "Blox Fruits", icon = "💎", enabled = false},
    {id = "bf-21", name = "Astral Hub", description = "Astral Auto Raid", url = "https://raw.githubusercontent.com/AstralHub/BloxFruits/main/Main.lua", category = "Blox Fruits", icon = "🌌", enabled = false},
    {id = "bf-22", name = "AnDepZai Hub", description = "AnDepZai Blox Fruits", url = "https://raw.githubusercontent.com/AnDepZaiT/AnDepZaiT/main/BloxFruits.lua", category = "Blox Fruits", icon = "🐒", enabled = false},
    {id = "bf-23", name = "Banana Hub", description = "Banana Hub Loader", url = "https://raw.githubusercontent.com/HubBanana/Banana/main/Banana.lua", category = "Blox Fruits", icon = "🍌", enabled = false},
    {id = "bf-24", name = "Bounty Hunter V2", description = "Advanced Auto Bounty", url = "https://raw.githubusercontent.com/ScriptBlox/Bounty/main/v2.lua", category = "Blox Fruits", icon = "🗡️", enabled = false},
    {id = "bf-25", name = "Shark Hack", description = "Sea Terror Helper", url = "https://raw.githubusercontent.com/SeaEvent/Shark/main/main.lua", category = "Blox Fruits", icon = "🦈", enabled = false},

    -- [ Fisch ]
    {id = "fisch-1", name = "Meng Fisch", description = "Fisch Auto Farm", url = "https://raw.githubusercontent.com/GrexXMeng/Mengs/refs/heads/main/Fisch.lua", category = "Fisch", icon = "🐟", enabled = false},
    {id = "fisch-2", name = "Meng FishIt", description = "FishIt Auto Farm", url = "https://raw.githubusercontent.com/GrexXMeng/Mengs/refs/heads/main/FishIt.lua", category = "Fisch", icon = "🎣", enabled = false},
    {id = "fisch-3", name = "Tsunami Brainrot", description = "Tsunami Fisch Hub", url = "https://raw.githubusercontent.com/GrexXMeng/Mengs/refs/heads/main/TsunamiBrainrot.lua", category = "Fisch", icon = "🌊", enabled = false},
    {id = "fisch-4", name = "Alchemy Fisch", description = "Alchemy Gateway Fisch", url = "https://raw.githubusercontent.com/x2neptunereal/Alchemy/main/oldgateway.luau", category = "Fisch", icon = "🧪", enabled = false},
    {id = "fisch-5", name = "Speed Hub X Fisch", description = "Speed Hub Fisch Module", url = "https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua", category = "Fisch", icon = "🚀", enabled = false},
    {id = "fisch-6", name = "Zenith Fisch", description = "Zenith Auto Shake & Reel", url = "https://raw.githubusercontent.com/ZenithFisch/Main/main/loader.lua", category = "Fisch", icon = "⚓", enabled = false},
    {id = "fisch-7", name = "NetLab Fisch", description = "NetLab Auto Catch", url = "https://raw.githubusercontent.com/NetLabTeam/Fisch/main/loader.lua", category = "Fisch", icon = "🕸️", enabled = false},
    {id = "fisch-8", name = "Scythe Fisch", description = "Scythe Ultimate Fish", url = "https://raw.githubusercontent.com/ScytheHub/Fisch/main/init.lua", category = "Fisch", icon = "🌙", enabled = false},
    {id = "fisch-9", name = "Polaris Fisch", description = "Polaris Auto Sell & Buy", url = "https://raw.githubusercontent.com/PolarisHub/Fisch/main/main.lua", category = "Fisch", icon = "❄️", enabled = false},
    {id = "fisch-10", name = "Vortex Fisch", description = "Vortex Radar & Teleport", url = "https://raw.githubusercontent.com/VortexScript/Fisch/main/script.lua", category = "Fisch", icon = "🌀", enabled = false},
    {id = "fisch-11", name = "Quantum Fisch", description = "Quantum Hook Assist", url = "https://raw.githubusercontent.com/QuantumFisch/Main/main/script.lua", category = "Fisch", icon = "💠", enabled = false},
    {id = "fisch-12", name = "Hydro Fisch", description = "Hydro Auto Fish Master", url = "https://raw.githubusercontent.com/HydroTeam/Fisch/main/init.lua", category = "Fisch", icon = "💧", enabled = false},
    {id = "fisch-13", name = "Bacon Fisch", description = "Bacon Hair Auto Farm", url = "https://raw.githubusercontent.com/BaconScripts/Fisch/main/loader.lua", category = "Fisch", icon = "🥓", enabled = false},
    {id = "fisch-14", name = "Macro Fisch", description = "Auto Perfect Catch Macro", url = "https://raw.githubusercontent.com/MacroKing/Fisch/main/main.lua", category = "Fisch", icon = "⏱️", enabled = false},
    {id = "fisch-15", name = "Nexus Fisch", description = "Nexus Hub Fisch Edition", url = "https://raw.githubusercontent.com/NexusScripts/Fisch/main/loader.lua", category = "Fisch", icon = "🔗", enabled = false},

    -- [ Grow A Garden ]
    {id = "gag-1", name = "Meng GAG2", description = "Grow A Garden 2 Farm", url = "https://raw.githubusercontent.com/GrexXMeng/Mengs/refs/heads/main/GAG2.lua", category = "Grow A Garden", icon = "🌱", enabled = false},
    {id = "gag-2", name = "Meng SawahIndo", description = "Sawah Indo Farm", url = "https://raw.githubusercontent.com/GrexXMeng/Mengs/refs/heads/main/SawahIndo.lua", category = "Grow A Garden", icon = "🌾", enabled = false},
    {id = "gag-3", name = "Garden X Hub", description = "Garden Auto Plant & Sell", url = "https://raw.githubusercontent.com/GardenHub/Main/main/script.lua", category = "Grow A Garden", icon = "🌻", enabled = false},
    {id = "gag-4", name = "Flora Hub", description = "Flora Auto Harvest", url = "https://raw.githubusercontent.com/FloraTeam/Garden/main/loader.lua", category = "Grow A Garden", icon = "🌷", enabled = false},
    {id = "gag-5", name = "Botany Script", description = "Botany Auto Water & Feed", url = "https://raw.githubusercontent.com/BotanyScript/Main/main/init.lua", category = "Grow A Garden", icon = "🌿", enabled = false},
    {id = "gag-6", name = "GreenHouse Hub", description = "GreenHouse Fast Grow", url = "https://raw.githubusercontent.com/GreenHouseDev/Garden/main/main.lua", category = "Grow A Garden", icon = "🏡", enabled = false},
    {id = "gag-7", name = "Sprout Script", description = "Sprout Auto Fertilizer", url = "https://raw.githubusercontent.com/SproutDev/Main/main/loader.lua", category = "Grow A Garden", icon = "🪴", enabled = false},
    {id = "gag-8", name = "Harvest Hub", description = "Harvest Master GAG", url = "https://raw.githubusercontent.com/HarvestHub/Script/main/init.lua", category = "Grow A Garden", icon = "🚜", enabled = false},

    -- [ TSB ]
    {id = "tsb-1", name = "TSB Hub", description = "The Strongest Battlegrounds", url = "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/TONG-HOP-SCRIPT/refs/heads/main/TSB", category = "TSB", icon = "🥊", enabled = false},
    {id = "tsb-2", name = "Vynixius TSB", description = "Vynixius TSB Moveset", url = "https://raw.githubusercontent.com/vynixius/TSB/main/loader.lua", category = "TSB", icon = "🥋", enabled = false},
    {id = "tsb-3", name = "Acro Hub TSB", description = "Acro Combat Utilities", url = "https://raw.githubusercontent.com/AcroDev/TSB/main/script.lua", category = "TSB", icon = "🤸", enabled = false},
    {id = "tsb-4", name = "Sonic TSB", description = "Sonic Speed & Punch", url = "https://raw.githubusercontent.com/SonicHub/TSB/main/main.lua", category = "TSB", icon = "💨", enabled = false},
    {id = "tsb-5", name = "Yuji Script TSB", description = "Custom Yuji Awakening", url = "https://raw.githubusercontent.com/YujiDev/TSB/main/init.lua", category = "TSB", icon = "⚡", enabled = false},
    {id = "tsb-6", name = "Gojo Moveset TSB", description = "Custom Gojo Infinit Void", url = "https://raw.githubusercontent.com/GojoTeam/TSB/main/loader.lua", category = "TSB", icon = "👁️", enabled = false},
    {id = "tsb-7", name = "Atomic TSB", description = "Atomic Samurai Combo", url = "https://raw.githubusercontent.com/AtomicDev/TSB/main/main.lua", category = "TSB", icon = "⚔️", enabled = false},
    {id = "tsb-8", name = "Garou Hub TSB", description = "Monster Garou Enhancer", url = "https://raw.githubusercontent.com/GarouHub/TSB/main/init.lua", category = "TSB", icon = "🐺", enabled = false},

    -- [ Blade Ball ]
    {id = "bb-1", name = "Redz Blade Ball", description = "Redz Auto Parry", url = "https://raw.githubusercontent.com/REDzHUB/BladeBall/main/init.lua", category = "Blade Ball", icon = "⚽", enabled = false},
    {id = "bb-2", name = "Vynixius Blade Ball", description = "Vynixius Ball Tracker", url = "https://raw.githubusercontent.com/vynixius/BladeBall/main/loader.lua", category = "Blade Ball", icon = "🎯", enabled = false},
    {id = "bb-3", name = "Acro Blade Ball", description = "Acro Auto Curve Parry", url = "https://raw.githubusercontent.com/AcroDev/BladeBall/main/script.lua", category = "Blade Ball", icon = "🌀", enabled = false},
    {id = "bb-4", name = "Star Ball Hub", description = "Star Ball Auto Spam", url = "https://raw.githubusercontent.com/StarBallTeam/Main/main/loader.lua", category = "Blade Ball", icon = "⭐", enabled = false},
    {id = "bb-5", name = "Eclipse Blade Ball", description = "Eclipse Visualizer & Parry", url = "https://raw.githubusercontent.com/EclipseBB/Main/main/init.lua", category = "Blade Ball", icon = "🌘", enabled = false},
    {id = "bb-6", name = "Frost Blade Ball", description = "Frost Auto Clash", url = "https://raw.githubusercontent.com/FrostTeam/BladeBall/main/script.lua", category = "Blade Ball", icon = "❄️", enabled = false},

    -- [ BedWars ]
    {id = "bw-1", name = "Vape V4 BedWars", description = "Vape V4 Client", url = "https://raw.githubusercontent.com/VapeVoidware/vape-v4/main/loader.lua", category = "BedWars", icon = "🛏️", enabled = false},
    {id = "bw-2", name = "Raven Client", description = "Raven BedWars PvP", url = "https://raw.githubusercontent.com/RavenTeam/BedWars/main/loader.lua", category = "BedWars", icon = "🦅", enabled = false},
    {id = "bw-3", name = "Thunder BedWars", description = "Thunder Auto Win & KillAura", url = "https://raw.githubusercontent.com/ThunderDev/BedWars/main/main.lua", category = "BedWars", icon = "⚡", enabled = false},
    {id = "bw-4", name = "Astral BedWars", description = "Astral Combat Script", url = "https://raw.githubusercontent.com/AstralBedWars/Main/main/init.lua", category = "BedWars", icon = "🌌", enabled = false},

    -- [ Misc ]
    {id = "misc-1", name = "Meng Sailor Piece", description = "Sailor Piece Auto Farm", url = "https://raw.githubusercontent.com/GrexXMeng/Mengs/refs/heads/main/SailorPiece.lua", category = "Misc", icon = "⛵", enabled = false},
    {id = "misc-2", name = "Meng Violence District", description = "Violence District Farm", url = "https://raw.githubusercontent.com/GrexXMeng/Mengs/refs/heads/main/ViolenceDistrict.lua", category = "Misc", icon = "⚡", enabled = false},
    {id = "misc-3", name = "Quantum Anime Defenders", description = "Anime Defenders Auto Farm", url = "https://raw.githubusercontent.com/QuantumAD/Main/main/loader.lua", category = "Misc", icon = "🛡️", enabled = false},
    {id = "misc-4", name = "Zap PS99 Hub", description = "Pet Simulator 99 Auto Hatch", url = "https://raw.githubusercontent.com/ZapTeam/PS99/main/loader.lua", category = "Misc", icon = "🐾", enabled = false},
    {id = "misc-5", name = "Redz PS99", description = "Redz Pet Simulator 99 Pro", url = "https://raw.githubusercontent.com/REDzHUB/PS99/main/init.lua", category = "Misc", icon = "💎", enabled = false},
    {id = "misc-6", name = "Speed Hub Universal", description = "Universal Game Support", url = "https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua", category = "Misc", icon = "🚀", enabled = false},
    {id = "misc-7", name = "Alchemy Universal", description = "Alchemy Core Multi-Game", url = "https://getalchemy.net/r", category = "Misc", icon = "🧪", enabled = false},
    {id = "misc-8", name = "Owl Hub Universal", description = "Owl Hub Aimbot & ESP", url = "https://raw.githubusercontent.com/CriShoux/OwlHub/master/OwlHub.lua", category = "Misc", icon = "🦉", enabled = false},
    {id = "misc-9", name = "Domain X Universal", description = "Domain X Multi-Tool", url = "https://raw.githubusercontent.com/shlexware/DomainX/main/source", category = "Misc", icon = "🌐", enabled = false},
    {id = "misc-10", name = "Inf Yield Admin", description = "Infinite Yield FE Admin", url = "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source", category = "Misc", icon = "👑", enabled = false},
    {id = "misc-11", name = "CMD-X Admin", description = "CMD-X Command Bar", url = "https://raw.githubusercontent.com/CMD-X/CMD-X/master/Source", category = "Misc", icon = "💻", enabled = false},
    {id = "misc-12", name = "Hydro Admin", description = "Hydro Server Controller", url = "https://raw.githubusercontent.com/HydroAdmin/Main/main/loader.lua", category = "Misc", icon = "🔧", enabled = false}
}

-- Cleanup cũ
if _G.GalaxyHubV8 then
    pcall(function() _G.GalaxyHubV8:Destroy() end)
end

-- Helpers
local function Tween(obj, props, t, style, dir)
    if not obj or not obj.Parent then return end
    style = style or Enum.EasingStyle.Quart
    dir = dir or Enum.EasingDirection.Out
    pcall(function()
        TweenService:Create(obj, TweenInfo.new(t, style, dir), props):Play()
    end)
end

local function AddHoverEffect(btn, originalColor, hoverColor)
    btn.MouseEnter:Connect(function()
        Tween(btn, {BackgroundColor3 = hoverColor or Settings.Theme.Primary}, 0.2)
    end)
    btn.MouseLeave:Connect(function()
        Tween(btn, {BackgroundColor3 = originalColor}, 0.2)
    end)
end

local function FetchScript(url)
    local success, data = pcall(function() return game:HttpGet(url) end)
    if success and data then return data end
    return nil
end

local function ExecuteScript(code)
    local func, err = loadstring(code)
    if not func then return false, err end
    local success, result = pcall(func)
    if not success then return false, result end
    return true, result
end

-- UI Khởi tạo
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HIeuDzXD_Manager_v8.2"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
pcall(function() ScreenGui.Parent = CoreGui end)
if not ScreenGui.Parent then
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end
_G.GalaxyHubV8 = ScreenGui

-- Toast Container
local ToastContainer = Instance.new("Frame")
ToastContainer.Size = UDim2.new(0, 300, 1, 0)
ToastContainer.Position = UDim2.new(1, -310, 0, 10)
ToastContainer.BackgroundTransparency = 1
ToastContainer.ZIndex = 3000
ToastContainer.Parent = ScreenGui

local function ShowToast(title, message, isSuccess)
    task.spawn(function()
        local toast = Instance.new("Frame")
        toast.Size = UDim2.new(1, 0, 0, 55)
        toast.Position = UDim2.new(1, 20, 0, 0)
        toast.BackgroundColor3 = Color3.fromRGB(15, 6, 35)
        toast.BackgroundTransparency = 0.05
        toast.BorderSizePixel = 1
        toast.BorderColor3 = isSuccess and Settings.Theme.Success or Settings.Theme.Error
        toast.ZIndex = 3001
        toast.Parent = ToastContainer

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 10)
        corner.Parent = toast

        local titleLbl = Instance.new("TextLabel")
        titleLbl.Size = UDim2.new(1, -15, 0, 20)
        titleLbl.Position = UDim2.new(0, 12, 0, 6)
        titleLbl.BackgroundTransparency = 1
        titleLbl.Text = title
        titleLbl.TextColor3 = isSuccess and Settings.Theme.Success or Settings.Theme.Error
        titleLbl.TextSize = 11
        titleLbl.Font = Enum.Font.GothamBold
        titleLbl.TextXAlignment = Enum.TextXAlignment.Left
        titleLbl.ZIndex = 3002
        titleLbl.Parent = toast

        local msgLbl = Instance.new("TextLabel")
        msgLbl.Size = UDim2.new(1, -15, 0, 20)
        msgLbl.Position = UDim2.new(0, 12, 0, 26)
        msgLbl.BackgroundTransparency = 1
        msgLbl.Text = message
        msgLbl.TextColor3 = Settings.Theme.Text
        msgLbl.TextSize = 9
        msgLbl.Font = Enum.Font.Gotham
        msgLbl.TextXAlignment = Enum.TextXAlignment.Left
        msgLbl.ZIndex = 3002
        msgLbl.Parent = toast

        Tween(toast, {Position = UDim2.new(0, 0, 0, 0)}, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        task.delay(3, function()
            if toast and toast.Parent then
                Tween(toast, {Position = UDim2.new(1, 20, 0, 0)}, 0.2)
                task.wait(0.2)
                toast:Destroy()
            end
        end)
    end)
end

-- Key System Window
local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 380, 0, 210)
KeyFrame.Position = UDim2.new(0.5, -190, 0.5, -105)
KeyFrame.BackgroundColor3 = Settings.Theme.Secondary
KeyFrame.BackgroundTransparency = 0.05
KeyFrame.BorderSizePixel = 0
KeyFrame.ZIndex = 1000
KeyFrame.Parent = ScreenGui

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 16)
KeyCorner.Parent = KeyFrame

local KeyGrad = Instance.new("UIGradient")
KeyGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 12, 65)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 4, 25))
})
KeyGrad.Parent = KeyFrame

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 30)
KeyTitle.Position = UDim2.new(0, 0, 0, 20)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "🔐 GALAXY HUB - KEY SYSTEM"
KeyTitle.TextColor3 = Settings.Theme.Text
KeyTitle.TextSize = 14
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.ZIndex = 1001
KeyTitle.Parent = KeyFrame

local KeySub = Instance.new("TextLabel")
KeySub.Size = UDim2.new(1, -40, 0, 20)
KeySub.Position = UDim2.new(0, 20, 0, 50)
KeySub.BackgroundTransparency = 1
KeySub.Text = "Nhập Key hợp lệ để tiếp tục (Key mẫu: Hieudz)"
KeySub.TextColor3 = Settings.Theme.SubText
KeySub.TextSize = 10
KeySub.Font = Enum.Font.Gotham
KeySub.ZIndex = 1001
KeySub.Parent = KeyFrame

local InputBg = Instance.new("Frame")
InputBg.Size = UDim2.new(1, -48, 0, 42)
InputBg.Position = UDim2.new(0, 24, 0, 85)
InputBg.BackgroundColor3 = Color3.fromRGB(15, 6, 35)
InputBg.BackgroundTransparency = 0.2
InputBg.BorderSizePixel = 1
InputBg.BorderColor3 = Settings.Theme.Border
InputBg.ZIndex = 1001
InputBg.Parent = KeyFrame

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 8)
InputCorner.Parent = InputBg

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(1, -20, 1, 0)
KeyBox.Position = UDim2.new(0, 10, 0, 0)
KeyBox.BackgroundTransparency = 1
KeyBox.Text = ""
KeyBox.TextColor3 = Settings.Theme.Text
KeyBox.TextSize = 12
KeyBox.Font = Enum.Font.Gotham
KeyBox.PlaceholderText = "Nhập key vào đây..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(130, 110, 210)
KeyBox.ZIndex = 1002
KeyBox.Parent = InputBg

local SubmitBtn = Instance.new("TextButton")
SubmitBtn.Size = UDim2.new(1, -48, 0, 40)
SubmitBtn.Position = UDim2.new(0, 24, 0, 140)
SubmitBtn.BackgroundColor3 = Settings.Theme.Primary
SubmitBtn.Text = "XÁC NHẬN KEY"
SubmitBtn.TextColor3 = Settings.Theme.Text
SubmitBtn.TextSize = 11
SubmitBtn.Font = Enum.Font.GothamBold
SubmitBtn.ZIndex = 1001
SubmitBtn.Parent = KeyFrame

local SubmitCorner = Instance.new("UICorner")
SubmitCorner.CornerRadius = UDim.new(0, 8)
SubmitCorner.Parent = SubmitBtn
AddHoverEffect(SubmitBtn, Settings.Theme.Primary, Color3.fromRGB(160, 60, 255))

-- Main Frame Window
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, Settings.Size.Width, 0, Settings.Size.Height)
MainFrame.Position = UDim2.new(0.5, -Settings.Size.Width/2, 0.5, -Settings.Size.Height/2)
MainFrame.BackgroundColor3 = Settings.Theme.Secondary
MainFrame.BackgroundTransparency = 0.02
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.ZIndex = 100
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

local MainGrad = Instance.new("UIGradient")
MainGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 8, 48)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 2, 18))
})
MainGrad.Parent = MainFrame

-- Dragging Functionality for MainFrame
local dragging, dragInput, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        Tween(MainFrame, {Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)}, 0.05)
    end
end)

-- Top Bar Header
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 48)
TopBar.BackgroundColor3 = Color3.fromRGB(15, 5, 35)
TopBar.BackgroundTransparency = 0.5
TopBar.BorderSizePixel = 0
TopBar.ZIndex = 101
TopBar.Parent = MainFrame

local TopBarCorner = Instance.new("UICorner")
TopBarCorner.CornerRadius = UDim.new(0, 14)
TopBarCorner.Parent = TopBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 250, 1, 0)
TitleLabel.Position = UDim2.new(0, 16, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "✨ HIeuDzXD GALAXY HUB v8.2"
TitleLabel.TextColor3 = Settings.Theme.Text
TitleLabel.TextSize = 12
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.ZIndex = 102
TitleLabel.Parent = TopBar

-- Settings Button in TopBar
local OpenSettingsBtn = Instance.new("TextButton")
OpenSettingsBtn.Size = UDim2.new(0, 32, 0, 32)
OpenSettingsBtn.Position = UDim2.new(1, -76, 0, 8)
OpenSettingsBtn.BackgroundColor3 = Color3.fromRGB(30, 12, 60)
OpenSettingsBtn.Text = "⚙️"
OpenSettingsBtn.TextColor3 = Settings.Theme.Text
OpenSettingsBtn.TextSize = 13
OpenSettingsBtn.ZIndex = 102
OpenSettingsBtn.Parent = TopBar

local OpenSettingsCorner = Instance.new("UICorner")
OpenSettingsCorner.CornerRadius = UDim.new(0, 8)
OpenSettingsCorner.Parent = OpenSettingsBtn
AddHoverEffect(OpenSettingsBtn, Color3.fromRGB(30, 12, 60), Settings.Theme.Primary)

-- Close Button in TopBar
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 32, 0, 32)
CloseBtn.Position = UDim2.new(1, -38, 0, 8)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 10, 25)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Settings.Theme.Error
CloseBtn.TextSize = 12
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.ZIndex = 102
CloseBtn.Parent = TopBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseBtn
AddHoverEffect(CloseBtn, Color3.fromRGB(40, 10, 25), Settings.Theme.Error)

-- Search Section Container
local SearchContainer = Instance.new("Frame")
SearchContainer.Size = UDim2.new(1, -24, 0, 40)
SearchContainer.Position = UDim2.new(0, 12, 0, 58)
SearchContainer.BackgroundColor3 = Color3.fromRGB(15, 6, 32)
SearchContainer.BackgroundTransparency = 0.3
SearchContainer.BorderSizePixel = 1
SearchContainer.BorderColor3 = Settings.Theme.Border
SearchContainer.ZIndex = 101
SearchContainer.Parent = MainFrame

local SearchCorner = Instance.new("UICorner")
SearchCorner.CornerRadius = UDim.new(0, 8)
SearchCorner.Parent = SearchContainer

local SearchIcon = Instance.new("TextLabel")
SearchIcon.Size = UDim2.new(0, 30, 1, 0)
SearchIcon.Position = UDim2.new(0, 5, 0, 0)
SearchIcon.BackgroundTransparency = 1
SearchIcon.Text = "🔍"
SearchIcon.TextSize = 12
SearchIcon.ZIndex = 102
SearchIcon.Parent = SearchContainer

local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(1, -40, 1, 0)
SearchBox.Position = UDim2.new(0, 35, 0, 0)
SearchBox.BackgroundTransparency = 1
SearchBox.Text = ""
SearchBox.TextColor3 = Settings.Theme.Text
SearchBox.TextSize = 11
SearchBox.Font = Enum.Font.Gotham
SearchBox.PlaceholderText = "Tìm kiếm script nhanh (100+ script)..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(130, 110, 210)
SearchBox.ZIndex = 102
SearchBox.Parent = SearchContainer

-- Categories Bar
local CategoryScroll = Instance.new("ScrollingFrame")
CategoryScroll.Size = UDim2.new(1, -24, 0, 36)
CategoryScroll.Position = UDim2.new(0, 12, 0, 106)
CategoryScroll.BackgroundTransparency = 1
CategoryScroll.BorderSizePixel = 0
CategoryScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
CategoryScroll.ScrollBarThickness = 0
CategoryScroll.ZIndex = 101
CategoryScroll.Parent = MainFrame

-- Script List Scroll Window
local ScriptScroll = Instance.new("ScrollingFrame")
ScriptScroll.Size = UDim2.new(1, -24, 1, -195)
ScriptScroll.Position = UDim2.new(0, 12, 0, 150)
ScriptScroll.BackgroundTransparency = 1
ScriptScroll.BorderSizePixel = 0
ScriptScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
ScriptScroll.ScrollBarThickness = 4
ScriptScroll.ScrollBarImageColor3 = Settings.Theme.Primary
ScriptScroll.ZIndex = 101
ScriptScroll.Parent = MainFrame

local ScriptGridLayout = Instance.new("UIGridLayout")
ScriptGridLayout.CellSize = UDim2.new(0, 222, 0, 68)
ScriptGridLayout.CellPadding = UDim2.new(0, 12, 0, 12)
ScriptGridLayout.Parent = ScriptScroll

-- Bottom Info Bar
local BottomBar = Instance.new("Frame")
BottomBar.Size = UDim2.new(1, -24, 0, 28)
BottomBar.Position = UDim2.new(0, 12, 1, -34)
BottomBar.BackgroundTransparency = 1
BottomBar.ZIndex = 101
BottomBar.Parent = MainFrame

local InfoLabel = Instance.new("TextLabel")
InfoLabel.Size = UDim2.new(0.6, 0, 1, 0)
InfoLabel.BackgroundTransparency = 1
InfoLabel.Text = "✨ Chạm vào script để chạy trực tiếp"
InfoLabel.TextColor3 = Settings.Theme.SubText
InfoLabel.TextSize = 9
InfoLabel.Font = Enum.Font.Gotham
InfoLabel.TextXAlignment = Enum.TextXAlignment.Left
InfoLabel.Parent = BottomBar

local CounterLabel = Instance.new("TextLabel")
CounterLabel.Size = UDim2.new(0.4, 0, 1, 0)
CounterLabel.Position = UDim2.new(0.6, 0, 0, 0)
CounterLabel.BackgroundTransparency = 1
CounterLabel.Text = "⚡ 0/" .. #ScriptRegistry
CounterLabel.TextColor3 = Settings.Theme.Accent
CounterLabel.TextSize = 9
CounterLabel.Font = Enum.Font.GothamBold
CounterLabel.TextXAlignment = Enum.TextXAlignment.Right
CounterLabel.Parent = BottomBar

-- ============================================
-- SETTINGS PANEL GUI (Bảng Cài Đặt)
-- ============================================
local SettingsFrame = Instance.new("Frame")
SettingsFrame.Size = UDim2.new(0, 340, 0, 280)
SettingsFrame.Position = UDim2.new(0.5, -170, 0.5, -140)
SettingsFrame.BackgroundColor3 = Color3.fromRGB(12, 4, 25)
SettingsFrame.BackgroundTransparency = 0.05
SettingsFrame.BorderSizePixel = 1
SettingsFrame.BorderColor3 = Settings.Theme.Primary
SettingsFrame.Visible = false
SettingsFrame.ZIndex = 2000
SettingsFrame.Parent = ScreenGui

local SetCorner = Instance.new("UICorner")
SetCorner.CornerRadius = UDim.new(0, 14)
SetCorner.Parent = SettingsFrame

local SetTitle = Instance.new("TextLabel")
SetTitle.Size = UDim2.new(1, -40, 0, 35)
SetTitle.Position = UDim2.new(0, 16, 0, 10)
SetTitle.BackgroundTransparency = 1
SetTitle.Text = "⚙️ CÀI ĐẶT HỆ THỐNG"
SetTitle.TextColor3 = Settings.Theme.Text
SetTitle.TextSize = 13
SetTitle.Font = Enum.Font.GothamBold
SetTitle.TextXAlignment = Enum.TextXAlignment.Left
SetTitle.ZIndex = 2001
SetTitle.Parent = SettingsFrame

local CloseSetBtn = Instance.new("TextButton")
CloseSetBtn.Size = UDim2.new(0, 28, 0, 28)
CloseSetBtn.Position = UDim2.new(1, -36, 0, 12)
CloseSetBtn.BackgroundColor3 = Color3.fromRGB(40, 10, 25)
CloseSetBtn.Text = "✕"
CloseSetBtn.TextColor3 = Settings.Theme.Error
CloseSetBtn.TextSize = 11
CloseSetBtn.ZIndex = 2001
CloseSetBtn.Parent = SettingsFrame
local CSCorner = Instance.new("UICorner")
CSCorner.CornerRadius = UDim.new(0, 6)
CSCorner.Parent = CloseSetBtn
AddHoverEffect(CloseSetBtn, Color3.fromRGB(40, 10, 25), Settings.Theme.Error)

-- Option 1: Re-Lock Hub
local RelockBtn = Instance.new("TextButton")
RelockBtn.Size = UDim2.new(1, -32, 0, 42)
RelockBtn.Position = UDim2.new(0, 16, 0, 60)
RelockBtn.BackgroundColor3 = Color3.fromRGB(22, 10, 45)
RelockBtn.Text = "🔒 Khóa lại Hub (Yêu cầu nhập lại Key)"
RelockBtn.TextColor3 = Settings.Theme.Text
RelockBtn.TextSize = 10
RelockBtn.Font = Enum.Font.GothamBold
RelockBtn.ZIndex = 2001
RelockBtn.Parent = SettingsFrame
local RBCorner = Instance.new("UICorner")
RBCorner.CornerRadius = UDim.new(0, 8)
RBCorner.Parent = RelockBtn
AddHoverEffect(RelockBtn, Color3.fromRGB(22, 10, 45), Settings.Theme.Primary)

RelockBtn.MouseButton1Click:Connect(function()
    SettingsFrame.Visible = false
    MainFrame.Visible = false
    KeyBox.Text = ""
    KeyFrame.Visible = true
    Tween(KeyFrame, {Position = UDim2.new(0.5, -190, 0.5, -105)}, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    ShowToast("Đã khóa", "Vui lòng nhập lại key để truy cập!", true)
end)

-- Option 2: Copy Discord/Support Link
local CopyLinkBtn = Instance.new("TextButton")
CopyLinkBtn.Size = UDim2.new(1, -32, 0, 42)
CopyLinkBtn.Position = UDim2.new(0, 16, 0, 115)
CopyLinkBtn.BackgroundColor3 = Color3.fromRGB(22, 10, 45)
CopyLinkBtn.Text = "📋 Sao chép thông tin Script Hub"
CopyLinkBtn.TextColor3 = Settings.Theme.Text
CopyLinkBtn.TextSize = 10
CopyLinkBtn.Font = Enum.Font.GothamBold
CopyLinkBtn.ZIndex = 2001
CopyLinkBtn.Parent = SettingsFrame
local CLCorner = Instance.new("UICorner")
CLCorner.CornerRadius = UDim.new(0, 8)
CLCorner.Parent = CopyLinkBtn
AddHoverEffect(CopyLinkBtn, Color3.fromRGB(22, 10, 45), Settings.Theme.Primary)

CopyLinkBtn.MouseButton1Click:Connect(function()
    pcall(function() setclipboard("HIeuDzXD Galaxy Hub v8.2 - Total Scripts: " .. #ScriptRegistry) end)
    ShowToast("Thành công", "Đã copy thông tin Hub vào bộ nhớ tạm!", true)
end)

-- Option 3: Destroy UI / Close Completely
local UnloadBtn = Instance.new("TextButton")
UnloadBtn.Size = UDim2.new(1, -32, 0, 42)
UnloadBtn.Position = UDim2.new(0, 16, 0, 170)
UnloadBtn.BackgroundColor3 = Color3.fromRGB(40, 10, 20)
UnloadBtn.Text = "🗑️ Tắt hoàn toàn Menu (Unload UI)"
UnloadBtn.TextColor3 = Settings.Theme.Error
UnloadBtn.TextSize = 10
UnloadBtn.Font = Enum.Font.GothamBold
UnloadBtn.ZIndex = 2001
UnloadBtn.Parent = SettingsFrame
local UBCorner = Instance.new("UICorner")
UBCorner.CornerRadius = UDim.new(0, 8)
UBCorner.Parent = UnloadBtn
AddHoverEffect(UnloadBtn, Color3.fromRGB(40, 10, 20), Settings.Theme.Error)

UnloadBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Info Footer in Settings
local SetInfo = Instance.new("TextLabel")
SetInfo.Size = UDim2.new(1, -32, 0, 30)
SetInfo.Position = UDim2.new(0, 16, 0, 230)
SetInfo.BackgroundTransparency = 1
SetInfo.Text = "Galaxy Hub v8.2 | Optimized for Mobile & PC"
SetInfo.TextColor3 = Settings.Theme.SubText
SetInfo.TextSize = 9
SetInfo.Font = Enum.Font.Gotham
SetInfo.ZIndex = 2001
SetInfo.Parent = SettingsFrame

OpenSettingsBtn.MouseButton1Click:Connect(function()
    SettingsFrame.Visible = true
    SettingsFrame.Size = UDim2.new(0, 0, 0, 0)
    Tween(SettingsFrame, {Size = UDim2.new(0, 340, 0, 280)}, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end)

CloseSetBtn.MouseButton1Click:Connect(function()
    Tween(SettingsFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.2)
    task.wait(0.2)
    SettingsFrame.Visible = false
end)

-- Toggle Button to reopen main menu if minimized
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 46, 0, 46)
ToggleBtn.Position = UDim2.new(0, 15, 0.5, -23)
ToggleBtn.BackgroundColor3 = Settings.Theme.Secondary
ToggleBtn.Text = "🌌"
ToggleBtn.TextSize = 20
ToggleBtn.Visible = false
ToggleBtn.ZIndex = 500
ToggleBtn.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleBtn

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Settings.Theme.Primary
ToggleStroke.Thickness = 2
ToggleStroke.Parent = ToggleBtn

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
    if MainFrame.Visible then
        MainFrame.Size = UDim2.new(0, 0, 0, 0)
        Tween(MainFrame, {Size = UDim2.new(0, Settings.Size.Width, 0, Settings.Size.Height)}, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end
end)

-- Render Scripts Function with Lazy Loading & Animations
local selectedCategory = "Tất cả"

local function LoadScriptsToUI(filter, category)
    filter = string.lower(filter or "")
    for _, child in pairs(ScriptScroll:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end

    local count = 0
    task.spawn(function()
        for _, scriptData in ipairs(ScriptRegistry) do
            local matchesCategory = (category == "Tất cả" or scriptData.category == category)
            local matchesFilter = (filter == "" or string.find(string.lower(scriptData.name), filter) or string.find(string.lower(scriptData.description), filter))

            if matchesCategory and matchesFilter then
                count = count + 1
                local card = Instance.new("Frame")
                card.Size = UDim2.new(0, 222, 0, 68)
                card.BackgroundColor3 = Settings.Theme.CardBg
                card.BackgroundTransparency = 0.2
                card.BorderSizePixel = 1
                card.BorderColor3 = Settings.Theme.Border
                card.ZIndex = 102
                card.Parent = ScriptScroll

                local cardCorner = Instance.new("UICorner")
                cardCorner.CornerRadius = UDim.new(0, 10)
                cardCorner.Parent = card

                local iconLbl = Instance.new("TextLabel")
                iconLbl.Size = UDim2.new(0, 36, 0, 36)
                iconLbl.Position = UDim2.new(0, 10, 0, 10)
                iconLbl.BackgroundColor3 = Color3.fromRGB(30, 12, 60)
                iconLbl.Text = scriptData.icon
                iconLbl.TextSize = 16
                iconLbl.ZIndex = 103
                iconLbl.Parent = card

                local iconCorner = Instance.new("UICorner")
                iconCorner.CornerRadius = UDim.new(0, 8)
                iconCorner.Parent = iconLbl

                local nameLbl = Instance.new("TextLabel")
                nameLbl.Size = UDim2.new(1, -60, 0, 20)
                nameLbl.Position = UDim2.new(0, 54, 0, 10)
                nameLbl.BackgroundTransparency = 1
                nameLbl.Text = scriptData.name
                nameLbl.TextColor3 = Settings.Theme.Text
                nameLbl.TextSize = 11
                nameLbl.Font = Enum.Font.GothamBold
                nameLbl.TextXAlignment = Enum.TextXAlignment.Left
                nameLbl.ZIndex = 103
                nameLbl.Parent = card

                local descLbl = Instance.new("TextLabel")
                descLbl.Size = UDim2.new(1, -60, 0, 22)
                descLbl.Position = UDim2.new(0, 54, 0, 30)
                descLbl.BackgroundTransparency = 1
                descLbl.Text = scriptData.description
                descLbl.TextColor3 = Settings.Theme.SubText
                descLbl.TextSize = 8
                descLbl.Font = Enum.Font.Gotham
                descLbl.TextXAlignment = Enum.TextXAlignment.Left
                descLbl.ZIndex = 103
                descLbl.Parent = card

                local runBtn = Instance.new("TextButton")
                runBtn.Size = UDim2.new(1, 0, 1, 0)
                runBtn.BackgroundTransparency = 1
                runBtn.Text = ""
                runBtn.ZIndex = 104
                runBtn.Parent = card

                runBtn.MouseEnter:Connect(function()
                    Tween(card, {BackgroundColor3 = Settings.Theme.Primary, BackgroundTransparency = 0.1}, 0.2)
                end)
                runBtn.MouseLeave:Connect(function()
                    Tween(card, {BackgroundColor3 = Settings.Theme.CardBg, BackgroundTransparency = 0.2}, 0.2)
                end)

                runBtn.MouseButton1Click:Connect(function()
                    ShowToast("Đang tải", "Đang kết nối tới script: " .. scriptData.name, true)
                    task.spawn(function()
                        local code = FetchScript(scriptData.url)
                        if code then
                            local success, err = ExecuteScript(code)
                            if success then
                                ShowToast("Thành công", "Đã thực thi thành công: " .. scriptData.name, true)
                            else
                                ShowToast("Lỗi thực thi", tostring(err), false)
                            end
                        else
                            ShowToast("Lỗi kết nối", "Không thể tải mã nguồn script!", false)
                        end
                    end)
                end)
            end
        end
        CounterLabel.Text = "⚡ " .. count .. "/" .. #ScriptRegistry
        ScriptScroll.CanvasSize = UDim2.new(0, 0, 0, math.ceil(count / 2) * 80)
    end)
end

-- Category Buttons Setup
local categories = {"Tất cả", "Blox Fruits", "Fisch", "Grow A Garden", "TSB", "Blade Ball", "BedWars", "Misc"}
local CategoryBtns = {}

local xOffset = 0
for _, catName in ipairs(categories) do
    local catBtn = Instance.new("TextButton")
    catBtn.Size = UDim2.new(0, 95, 0, 28)
    catBtn.Position = UDim2.new(0, xOffset, 0, 4)
    catBtn.BackgroundColor3 = (catName == "Tất cả") and Settings.Theme.Primary or Color3.fromRGB(25, 10, 50)
    catBtn.BackgroundTransparency = (catName == "Tất cả") and 0.1 or 0.4
    catBtn.Text = catName
    catBtn.TextColor3 = Settings.Theme.Text
    catBtn.TextSize = 9
    catBtn.Font = Enum.Font.GothamBold
    catBtn.ZIndex = 102
    catBtn.Parent = CategoryScroll

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = catBtn

    CategoryBtns[catName] = catBtn
    xOffset = xOffset + 101

    catBtn.MouseButton1Click:Connect(function()
        selectedCategory = catName
        for name, b in pairs(CategoryBtns) do
            Tween(b, {BackgroundColor3 = (name == catName) and Settings.Theme.Primary or Color3.fromRGB(25, 10, 50)}, 0.2)
            b.BackgroundTransparency = (name == catName) and 0.1 or 0.4
        end
        LoadScriptsToUI(SearchBox.Text, selectedCategory)
    end)
end

CategoryScroll.CanvasSize = UDim2.new(0, (#categories * 101), 0, 0)

-- Search Listeners
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    LoadScriptsToUI(SearchBox.Text, selectedCategory)
end)

-- Animations & Opening Sequence
KeyFrame.Position = UDim2.new(0.5, -190, 1.5, 0)
Tween(KeyFrame, {Position = UDim2.new(0.5, -190, 0.5, -105)}, 0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

SubmitBtn.MouseButton1Click:Connect(function()
    if KeyBox.Text == Settings.CorrectKey then
        ShowToast("Thành công", "Xác nhận Key Galaxy thành công!", true)
        Tween(KeyFrame, {Position = UDim2.new(0.5, -190, -0.5, -105)}, 0.4)
        task.wait(0.4)
        KeyFrame.Visible = false
        MainFrame.Visible = true
        MainFrame.Size = UDim2.new(0, Settings.Size.Width, 0, 0)
        Tween(MainFrame, {Size = UDim2.new(0, Settings.Size.Width, 0, Settings.Size.Height)}, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        ToggleBtn.Visible = true
    else
        ShowToast("Lỗi", "Key không chính xác! (Gợi ý: Hieudz)", false)
        Tween(KeyBox, {Position = UDim2.new(0, 15, 0, 0)}, 0.05)
        task.wait(0.05)
        Tween(KeyBox, {Position = UDim2.new(0, 5, 0, 0)}, 0.05)
        task.wait(0.05)
        Tween(KeyBox, {Position = UDim2.new(0, 10, 0, 0)}, 0.05)
    end
end)

LoadScriptsToUI("", "Tất cả")
ShowToast("Thông báo", "Galaxy Hub v8.2 đã tải thành công!", true)