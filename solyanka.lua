-- ============================================================
-- SolyankaPaste HUB - ULTIMATE EDITION
-- Смесь всего самого лучшего из FogyHub, CandyZone, SP Hub, Vanguard
-- Стиль: Neon / Cyberpunk / Acid
-- Версия: 3.0 FINAL
-- ============================================================

local gp = getgenv and getgenv() or _G
if not gp.newproxy then gp.newproxy = function(bool) return setmetatable({}, {__metatable = bool and false or nil}) end end

if getgenv().SolyankaPaste_Cleanup then pcall(getgenv().SolyankaPaste_Cleanup) end

getgenv().SolyankaPaste_Connections = {}
getgenv().SolyankaPaste_Binds = {}
getgenv().SolyankaPaste_Active = true
local FOGY = getgenv()

FOGY.SolyankaPaste_Cleanup = function()
    FOGY.SolyankaPaste_Active = false
    for _, conn in ipairs(FOGY.SolyankaPaste_Connections or {}) do if conn then pcall(function() conn:Disconnect() end) end end
    FOGY.SolyankaPaste_Connections = {}
    for _, name in ipairs(FOGY.SolyankaPaste_Binds or {}) do pcall(function() game:GetService("RunService"):UnbindFromRenderStep(name) end) end
    FOGY.SolyankaPaste_Binds = {}
    pcall(function()
        local container = gethui and gethui() or game:GetService("CoreGui")
        for _, child in ipairs(container:GetChildren()) do if child.Name:find("SolyankaPaste") then child:Destroy() end end
    end)
end

local function addConnection(conn) table.insert(FOGY.SolyankaPaste_Connections, conn) return conn end
local function addBind(name, priority, func) pcall(function() game:GetService("RunService"):BindToRenderStep(name, priority, func) end) table.insert(FOGY.SolyankaPaste_Binds, name) end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local VirtualInputManager = game:GetService("VirtualInputManager")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local container = gethui and gethui() or game:GetService("CoreGui")

local currentLang = "ru"
local configFileName = "solyankapaste_settings.json"

-- ===================== ПЕРЕВОДЫ (СОКРАЩЕННЫЕ) =====================
local L = {
    ru = {
        Main = "Главная", Visuals = "Визуалы", WallHack = "WallHack", Combat = "Бой", AutoFarm = "Автофарм", Misc = "Разное", Settings = "Настройки",
        Language = "Язык", Unload = "Выгрузить", Info = "SolyankaPaste v3.0", Discord = "Дискорд", Copied = "Скопировано!",
        Enable = "Вкл", Disable = "Выкл", Color = "Цвет", Transparency = "Прозрачность", Rainbow = "Радуга", Speed = "Скорость",
        Radius = "Радиус", Height = "Высота", Lifetime = "Длительность", Style = "Стиль", ThroughWalls = "Сквозь стены",
        ChineseHat = "Китайская шляпа", Trail = "След", Gradient = "Градиент", ForceField = "Силовое поле",
        AuraTrailer = "Aura Trailer", ClassicAura = "Классическая аура", ParticleAura = "Партикл аура",
        SkinChanger = "Скинченджер", Username = "Ник", ApplySkin = "Применить", ScreenEffect = "Эффект экрана",
        AnimeImage = "Аниме", RoleESP = "ESP по ролям", MurdererColor = "Убийца", SheriffColor = "Шериф",
        InnocentColor = "Невинный", HeroColor = "Герой", ESPBox = "3D Box ESP", ESPSkeleton = "ESP Скелет",
        ESPTracers = "ESP Трассеры", ESPForceField = "ESP Силовое поле", ESPGun = "ESP Пистолет", ESPTraps = "ESP Ловушки",
        XRay = "X-Ray", NameESP = "Имена", ShowDistance = "Дистанция", Aimbot = "Аимбот", AimFOV = "FOV круг",
        FOVSize = "Размер FOV", Smoothness = "Плавность", AimPart = "Часть тела", AutoShoot = "Авто-выстрел",
        SilentAim = "Тихий аим", Wallbang = "Wallbang", ShootDelay = "Задержка", KillAura = "Kill Aura",
        KillAuraRange = "Радиус", KillAuraTargets = "Цели", AutoKillAll = "Авто-убийство всех", TeleportMode = "Режим ТП",
        Fling = "Флинг", FlingMurderer = "Флинг убийцы", FlingSheriff = "Флинг шерифа", FlingHero = "Флинг героя",
        FlingAll = "Флинг всех", FlingPower = "Сила", FlingSpinning = "Вращение", AutoDodge = "Уворот от ножа",
        DodgeDistance = "Дистанция", InfiniteJump = "Бесконечный прыжок", PlayerSpeed = "Скорость игрока",
        WalkSpeed = "Скорость бега", JumpPower = "Сила прыжка", Noclip = "Noclip", AntiFling = "Анти-флинг",
        Invisibility = "Невидимость", AutoCollectCoins = "Автосбор монет", FarmMode = "Режим фарма",
        FarmSpeed = "Скорость фарма", AutoFarmKill = "Авто-убийство (убийца)", KillDelay = "Задержка",
        EmoteSpam = "Спам эмоций", EmoteDelay = "Задержка эмоций", AutoKnifeThrow = "Авто-бросок ножа",
        TargetPriority = "Приоритет", AutoGrabGun = "Авто-подбор пистолета", GrabMode = "Режим подбора",
        FPSPing = "FPS/Ping", MobileButtons = "Моб. кнопки", LockButtons = "Заблокировать", ButtonScale = "Масштаб",
        ButtonFlingM = "Флинг М", ButtonFlingS = "Флинг Ш", ButtonFlingH = "Флинг Г", ButtonGrab = "Граб",
        ButtonSlide = "Слайд", ButtonNoclip = "Ноклип", ButtonKillAura = "Килаура", ButtonKillAll = "Геноцид",
        ButtonTP = "ТП", ButtonAimlock = "Аимлок", ButtonInvis = "Невидимка", ButtonShoot = "Выстрел",
        ButtonDodge = "Уворот", Save = "Сохранить", Load = "Загрузить", Reset = "Сбросить",
        Skybox = "Скайбокс", Atmosphere = "Атмосфера", Nebula = "Небула", Textures = "Текстуры",
        Radio = "Радио", RadioID = "ID трека", RadioURL = "Ссылка на MP3", RadioPlay = "Играть", RadioStop = "Стоп",
        RadioVolume = "Громкость", RadioLoop = "Зациклить", Hitbox = "Хитбокс", HitboxSize = "Размер",
        SmartHitbox = "Умный хитбокс", HitboxRoles = "Цели хитбокса", Aura = "Аура", AuraModel = "Модель",
        Particles = "Партиклы", ParticleColor = "Цвет частиц", Tracers = "Трассеры", TracerColor = "Цвет",
        BoxESP = "Box ESP", BoxColor = "Цвет боксов", BoxTransparency = "Прозрачность", BoxStyle = "Стиль",
        Skeleton = "Скелет", SkeletonColor = "Цвет скелета", GunESP = "ESP пистолета", TrapESP = "ESP ловушек",
        FFESP = "ESP силового поля", FFESPColor = "Цвет", XRayTrans = "Прозрачность X-Ray", NameColor = "Цвет имён",
        AimFOVColor = "Цвет FOV", AimFOVTrans = "Прозрачность FOV", DodgeKey = "Клавиша уворота",
        SpeedGlitch = "Спидглитч", SpeedGlitchPower = "Сила", AntiVoid = "Анти-войд", TeleportLobby = "ТП в лобби",
        TeleportMap = "ТП на карту", TeleportMurderer = "ТП к убийце", TeleportSheriff = "ТП к шерифу",
        TeleportPlayer = "ТП к игроку", SelectPlayer = "Выбрать игрока", ServerHop = "Смена сервера",
        Rejoin = "Переподключиться", HitboxExpand = "Расширить хитбокс", HitboxDefault = "Сбросить хитбокс",
        InfiniteJumpKey = "Клавиша беск. прыжка", NoclipKey = "Клавиша ноклипа", InvisKey = "Клавиша невидимости",
        FlingKey = "Клавиша флинга", GrabKey = "Клавиша граба", ShootKey = "Клавиша выстрела",
        DodgeKeyBind = "Клавиша уворота", 
    },
    en = {
        Main = "Main", Visuals = "Visuals", WallHack = "WallHack", Combat = "Combat", AutoFarm = "AutoFarm", Misc = "Misc", Settings = "Settings",
        Language = "Language", Unload = "Unload", Info = "SolyankaPaste v3.0", Discord = "Discord", Copied = "Copied!",
        Enable = "On", Disable = "Off", Color = "Color", Transparency = "Transparency", Rainbow = "Rainbow", Speed = "Speed",
        Radius = "Radius", Height = "Height", Lifetime = "Lifetime", Style = "Style", ThroughWalls = "Through Walls",
        ChineseHat = "Chinese Hat", Trail = "Trail", Gradient = "Gradient", ForceField = "ForceField",
        AuraTrailer = "Aura Trailer", ClassicAura = "Classic Aura", ParticleAura = "Particle Aura",
        SkinChanger = "Skin Changer", Username = "Username", ApplySkin = "Apply", ScreenEffect = "Screen Effect",
        AnimeImage = "Anime", RoleESP = "Role ESP", MurdererColor = "Murderer", SheriffColor = "Sheriff",
        InnocentColor = "Innocent", HeroColor = "Hero", ESPBox = "3D Box ESP", ESPSkeleton = "ESP Skeleton",
        ESPTracers = "ESP Tracers", ESPForceField = "ESP ForceField", ESPGun = "ESP Gun", ESPTraps = "ESP Traps",
        XRay = "X-Ray", NameESP = "Name ESP", ShowDistance = "Distance", Aimbot = "Aimbot", AimFOV = "Aim FOV",
        FOVSize = "FOV Size", Smoothness = "Smoothness", AimPart = "Aim Part", AutoShoot = "Auto-Shoot",
        SilentAim = "Silent Aim", Wallbang = "Wallbang", ShootDelay = "Delay", KillAura = "Kill Aura",
        KillAuraRange = "Range", KillAuraTargets = "Targets", AutoKillAll = "Auto Kill All", TeleportMode = "TP Mode",
        Fling = "Fling", FlingMurderer = "Fling Murderer", FlingSheriff = "Fling Sheriff", FlingHero = "Fling Hero",
        FlingAll = "Fling All", FlingPower = "Power", FlingSpinning = "Spinning", AutoDodge = "Auto-Dodge",
        DodgeDistance = "Distance", InfiniteJump = "Infinite Jump", PlayerSpeed = "Player Speed",
        WalkSpeed = "Walk Speed", JumpPower = "Jump Power", Noclip = "Noclip", AntiFling = "Anti-Fling",
        Invisibility = "Invisibility", AutoCollectCoins = "Auto Collect Coins", FarmMode = "Farm Mode",
        FarmSpeed = "Farm Speed", AutoFarmKill = "Auto Farm Kill", KillDelay = "Kill Delay",
        EmoteSpam = "Emote Spam", EmoteDelay = "Emote Delay", AutoKnifeThrow = "Auto Knife Throw",
        TargetPriority = "Priority", AutoGrabGun = "Auto Grab Gun", GrabMode = "Grab Mode",
        FPSPing = "FPS/Ping", MobileButtons = "Mobile Buttons", LockButtons = "Lock", ButtonScale = "Scale",
        ButtonFlingM = "Fling M", ButtonFlingS = "Fling S", ButtonFlingH = "Fling H", ButtonGrab = "Grab",
        ButtonSlide = "Slide", ButtonNoclip = "Noclip", ButtonKillAura = "KillAura", ButtonKillAll = "KillAll",
        ButtonTP = "TP", ButtonAimlock = "Aimlock", ButtonInvis = "Invis", ButtonShoot = "Shoot",
        ButtonDodge = "Dodge", Save = "Save", Load = "Load", Reset = "Reset",
        Skybox = "Skybox", Atmosphere = "Atmosphere", Nebula = "Nebula", Textures = "Textures",
        Radio = "Radio", RadioID = "Track ID", RadioURL = "MP3 Link", RadioPlay = "Play", RadioStop = "Stop",
        RadioVolume = "Volume", RadioLoop = "Loop", Hitbox = "Hitbox", HitboxSize = "Size",
        SmartHitbox = "Smart Hitbox", HitboxRoles = "Hitbox Targets", Aura = "Aura", AuraModel = "Model",
        Particles = "Particles", ParticleColor = "Particle Color", Tracers = "Tracers", TracerColor = "Color",
        BoxESP = "Box ESP", BoxColor = "Box Color", BoxTransparency = "Transparency", BoxStyle = "Style",
        Skeleton = "Skeleton", SkeletonColor = "Skeleton Color", GunESP = "Gun ESP", TrapESP = "Trap ESP",
        FFESP = "ForceField ESP", FFESPColor = "Color", XRayTrans = "X-Ray Transparency", NameColor = "Name Color",
        AimFOVColor = "FOV Color", AimFOVTrans = "FOV Transparency", DodgeKey = "Dodge Key",
        SpeedGlitch = "Speed Glitch", SpeedGlitchPower = "Power", AntiVoid = "Anti-Void", TeleportLobby = "TP Lobby",
        TeleportMap = "TP Map", TeleportMurderer = "TP Murderer", TeleportSheriff = "TP Sheriff",
        TeleportPlayer = "TP Player", SelectPlayer = "Select Player", ServerHop = "Server Hop",
        Rejoin = "Rejoin", HitboxExpand = "Expand Hitbox", HitboxDefault = "Reset Hitbox",
        InfiniteJumpKey = "Infinite Jump Key", NoclipKey = "Noclip Key", InvisKey = "Invis Key",
        FlingKey = "Fling Key", GrabKey = "Grab Key", ShootKey = "Shoot Key",
        DodgeKeyBind = "Dodge Key",
    }
}

local function T(key) return L[currentLang][key] or L["en"][key] or key end

-- ===================== СОХРАНЕНИЕ КОНФИГА =====================
local Config = {
    Language = "ru",
    Visuals = {},
    WallHack = {},
    Combat = {},
    AutoFarm = {},
    Misc = {},
    MobileButtons = {},
    ButtonPositions = {},
}

local function saveConfig()
    if writefile then pcall(function() writefile(configFileName, HttpService:JSONEncode(Config)) end) end
end

local function loadConfig()
    if readfile and isfile and isfile(configFileName) then
        pcall(function()
            local loaded = HttpService:JSONDecode(readfile(configFileName))
            if loaded then
                for k, v in pairs(loaded) do
                    if type(v) == "table" and type(Config[k]) == "table" then
                        for k2, v2 in pairs(v) do Config[k][k2] = v2 end
                    else Config[k] = v end
                end
                currentLang = Config.Language or "ru"
            end
        end)
    end
end
loadConfig()

local function setToggle(element, value) if element and element.Set then pcall(function() element:Set(value) end) end end
local function setSlider(element, value) if element and element.Set then pcall(function() element:Set(value) end) end end

-- ===================== WINDUI =====================
local WindUI
local success, result = pcall(function() return loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))() end)
if success and result then WindUI = result
else
    local fallbackSuccess, fallbackResult = pcall(function() return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))() end)
    if fallbackSuccess and fallbackResult then WindUI = fallbackResult end
end
if not WindUI then error("Failed to load WindUI") end

local Window = WindUI:CreateWindow({
    Title = "SolyankaPaste", Icon = "sparkles", Author = "v3.0",
    Folder = "SolyankaPaste", Size = UDim2.fromOffset(680, 560),
    Theme = "Dark", ToggleKey = Enum.KeyCode.RightControl,
})

-- ===================== ВКЛАДКИ =====================
local MainTab = Window:Tab({ Title = T("Main"), Icon = "home" })
local VisualsTab = Window:Tab({ Title = T("Visuals"), Icon = "palette" })
local WallHackTab = Window:Tab({ Title = T("WallHack"), Icon = "eye" })
local CombatTab = Window:Tab({ Title = T("Combat"), Icon = "swords" })
local AutoFarmTab = Window:Tab({ Title = T("AutoFarm"), Icon = "package" })
local MiscTab = Window:Tab({ Title = T("Misc"), Icon = "tool" })
local SettingsTab = Window:Tab({ Title = T("Settings"), Icon = "settings" })

-- ===================== ОСНОВНЫЕ ФУНКЦИИ =====================
local Murder, Sheriff, Hero, roles = nil, nil, nil, {}
local function getMurderer()
    if Murder then return Players:FindFirstChild(Murder) end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local bp = p:FindFirstChild("Backpack")
            if (bp and bp:FindFirstChild("Knife")) or p.Character:FindFirstChild("Knife") then return p end
        end
    end
    return nil
end
local function getSheriff()
    if Sheriff then return Players:FindFirstChild(Sheriff) end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local bp = p:FindFirstChild("Backpack")
            if (bp and (bp:FindFirstChild("Gun") or bp:FindFirstChild("Revolver"))) or p.Character:FindFirstChild("Gun") or p.Character:FindFirstChild("Revolver") then return p end
        end
    end
    return nil
end
local function getHero()
    if Hero then return Players:FindFirstChild(Hero) end
    local m, s = getMurderer(), getSheriff()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p ~= m and p ~= s and p.Character then
            local bp = p:FindFirstChild("Backpack")
            if (bp and (bp:FindFirstChild("Gun") or bp:FindFirstChild("Revolver"))) or p.Character:FindFirstChild("Gun") or p.Character:FindFirstChild("Revolver") then return p end
        end
    end
    return nil
end
local function IsAlive(p)
    local hum = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
    return hum and hum.Health > 0
end
local function safeTeleport(cf)
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hrp and hum then
        local wasAnchored = hrp.Anchored
        hrp.Velocity, hrp.RotVelocity = Vector3.new(), Vector3.new()
        hrp.Anchored, hum.PlatformStand = true, true
        hrp.CFrame, char:PivotTo(cf)
        task.wait(0.15)
        hrp.Velocity, hrp.RotVelocity = Vector3.new(), Vector3.new()
        hrp.Anchored, hum.PlatformStand = wasAnchored, false
    end
end

-- ===================== VISUAL FUNCTIONS =====================
local hatParts = {}
local function hat_remove() if hatParts[LocalPlayer.Character] then hatParts[LocalPlayer.Character]:Destroy() hatParts[LocalPlayer.Character] = nil end end
local function hat_add(char)
    task.wait(0.1)
    local head = char:FindFirstChild("Head")
    if not head then return end
    hat_remove()
    local hat = Instance.new("Part")
    hat.Name = "SolyankaHat"
    hat.Transparency = 0.3
    hat.Color = Color3.fromRGB(200, 180, 255)
    hat.Material = Enum.Material.Neon
    hat.CanCollide = false
    local mesh = Instance.new("SpecialMesh", hat)
    mesh.MeshId = "rbxassetid://1033714"
    mesh.Scale = Vector3.new(2.4, 1.6, 2.4)
    local weld = Instance.new("WeldConstraint", hat)
    weld.Part0, weld.Part1 = head, hat
    hat.CFrame = head.CFrame * CFrame.new(0, 1.1, 0)
    hat.Parent = char
    hatParts[char] = hat
end
local function hat_toggle(v) Config.Visuals.HatEnabled = v; if v then if LocalPlayer.Character then hat_add(LocalPlayer.Character) end else hat_remove() end end

-- СЛЕД
local trailParts = {}
local function trail_remove(char)
    if trailParts[char] then trailParts[char]:Destroy() trailParts[char] = nil end
    local torso = char and char:FindFirstChild("HumanoidRootPart")
    if torso then
        if torso:FindFirstChild("TrailAttach0") then torso.TrailAttach0:Destroy() end
        if torso:FindFirstChild("TrailAttach1") then torso.TrailAttach1:Destroy() end
    end
end
local function trail_add(char)
    local torso = char:FindFirstChild("HumanoidRootPart")
    if not torso then return end
    trail_remove(char)
    local a0 = Instance.new("Attachment", torso); a0.Name = "TrailAttach0"; a0.Position = Vector3.new(0,2,0)
    local a1 = Instance.new("Attachment", torso); a1.Name = "TrailAttach1"; a1.Position = Vector3.new(0,-2,0)
    local trail = Instance.new("Trail")
    trail.Attachment0, trail.Attachment1 = a0, a1
    trail.Lifetime = 0.5
    trail.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})
    trail.Color = ColorSequence.new(Color3.fromRGB(200,180,255))
    trail.LightEmission, trail.Enabled = 0.2, true
    trail.Parent = char
    trailParts[char] = trail
end
local function trail_toggle(v) Config.Visuals.TrailEnabled = v; if v then if LocalPlayer.Character then trail_add(LocalPlayer.Character) end else if LocalPlayer.Character then trail_remove(LocalPlayer.Character) end end end

-- СИЛОВОЕ ПОЛЕ
local ffOriginal = {}
local function ff_apply(char)
    ffOriginal[char] = {}
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") and part.Name ~= "SolyankaHat" then
            ffOriginal[char][part] = {Color = part.Color, Material = part.Material}
            part.Color, part.Material = Color3.fromRGB(150,150,180), Enum.Material.ForceField
        end
    end
end
local function ff_remove(char)
    if ffOriginal[char] then
        for part, data in pairs(ffOriginal[char]) do
            if part and part.Parent then part.Color, part.Material = data.Color, data.Material end
        end
        ffOriginal[char] = {}
    end
end
local function ff_toggle(v) Config.Visuals.FFEnabled = v; if v then if LocalPlayer.Character then ff_apply(LocalPlayer.Character) end else if LocalPlayer.Character then ff_remove(LocalPlayer.Character) end end end

-- AURA TRAILER
local function auraTrailer_toggle(v)
    Config.Visuals.AuraTrailerEnabled = v
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not hrp then return end
    for _, part in pairs(char:GetChildren()) do
        if part:IsA("BasePart") and part ~= hrp then
            if v then
                if not part:FindFirstChild("AuraTrailer") then
                    local trail = Instance.new("Trail", part); trail.Name = "AuraTrailer"; trail.Texture = "rbxassetid://1390780157"
                    local p1 = Instance.new("Attachment", part); p1.Name = "AuraPointer1"
                    local p2 = Instance.new("Attachment", hrp); p2.Name = "AuraPointer2"
                    trail.Attachment0, trail.Attachment1 = p1, p2
                    trail.Color = ColorSequence.new(Color3.fromRGB(255,150,200))
                    trail.Lifetime = 0.5
                end
            else
                if part:FindFirstChild("AuraTrailer") then part.AuraTrailer:Destroy() end
                if part:FindFirstChild("AuraPointer1") then part.AuraPointer1:Destroy() end
            end
        end
    end
    if not v then
        for _, obj in pairs(hrp:GetChildren()) do if obj.Name == "AuraPointer2" then obj:Destroy() end end
    end
end

-- ANIME IMAGE
local animeGui = nil
local function anime_toggle(v)
    Config.Visuals.AnimeEnabled = v
    if v then
        animeGui = Instance.new("ScreenGui", container); animeGui.Name = "SolyankaAnime"
        local img = Instance.new("ImageLabel", animeGui)
        img.Image = "http://www.roblox.com/asset/?id=117783035423570"
        img.Size, img.Position, img.AnchorPoint = UDim2.new(0,350,0,400), UDim2.new(1,-25,0,10), Vector2.new(1,0)
        img.BackgroundTransparency = 1
    else if animeGui then animeGui:Destroy(); animeGui = nil end end
end

-- SKIN CHANGER
local function applySkin(nick)
    if nick == "" then WindUI:Notify({Title=T("Error"), Content=T("NotFound"), Icon="x", Duration=2}) return end
    local uid = Players:GetUserIdFromNameAsync(nick)
    if not uid then WindUI:Notify({Title=T("Error"), Content=T("NotFound"), Icon="x", Duration=2}) return end
    local ok, model = pcall(function() return Players:GetCharacterAppearanceAsync(uid) end)
    if not ok or not model then WindUI:Notify({Title=T("Error"), Content=T("NotFound"), Icon="x", Duration=2}) return end
    local char = LocalPlayer.Character
    if not char then return end
    for _, inst in ipairs(char:GetChildren()) do
        if inst:IsA("Accessory") or inst:IsA("Hat") or inst:IsA("Shirt") or inst:IsA("Pants") or inst:IsA("ShirtGraphic") or inst:IsA("CharacterMesh") then inst:Destroy() end
    end
    for _, item in ipairs(model:GetChildren()) do
        if item:IsA("Shirt") or item:IsA("Pants") or item:IsA("ShirtGraphic") then item:Clone().Parent = char end
    end
    for _, acc in ipairs(model:GetChildren()) do
        if acc:IsA("Accessory") or acc:IsA("Hat") then
            local handle = acc:FindFirstChild("Handle")
            if handle then
                local weld = Instance.new("WeldConstraint")
                weld.Part0 = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
                weld.Part1 = handle
                weld.Parent = handle
                acc:Clone().Parent = char
            end
        end
    end
    WindUI:Notify({Title=T("Success"), Content=T("Success"), Icon="check", Duration=2})
end

-- SCREEN EFFECT
local screenConn = nil
local function screen_toggle(v)
    Config.Visuals.ScreenEnabled = v
    if screenConn then screenConn:Disconnect(); screenConn = nil end
    if v then
        screenConn = addConnection(RunService.RenderStepped:Connect(function()
            if Config.Visuals.ScreenEnabled then
                Camera.CFrame = Camera.CFrame * CFrame.new(0,0,0,1,0,0,0,(0.65+0.1),0,0,0,1)
            end
        end))
    end
end

-- ===================== ESP/WALLHACK =====================
local function getRoleColor(player)
    local m, s, h = getMurderer(), getSheriff(), getHero()
    if player == m then return Config.WallHack.MurdererColor or Color3.fromRGB(255,0,0)
    elseif player == s then return Config.WallHack.SheriffColor or Color3.fromRGB(0,0,255)
    elseif player == h then return Config.WallHack.HeroColor or Color3.fromRGB(255,215,0)
    else return Config.WallHack.InnocentColor or Color3.fromRGB(0,255,0) end
end

local function updateESP()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local char = p.Character
            local color = getRoleColor(p)
            if Config.WallHack.ESPEnabled then
                local hl = char:FindFirstChild("SolyankaESP")
                if not hl then hl = Instance.new("Highlight", char); hl.Name = "SolyankaESP"; hl.FillTransparency = 0.5; hl.OutlineTransparency = 0; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop end
                hl.FillColor, hl.OutlineColor = color, color
            else
                local hl = char:FindFirstChild("SolyankaESP")
                if hl then hl:Destroy() end
            end
            if Config.WallHack.BoxEnabled then
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local box = hrp:FindFirstChild("SolyankaBox")
                    if not box then box = Instance.new("BoxHandleAdornment", hrp); box.Name = "SolyankaBox"; box.Size = Vector3.new(4,5.5,2.5); box.AlwaysOnTop = true; box.ZIndex = 5; box.Transparency = 0.65 end
                    box.Color3 = Config.WallHack.BoxColor or Color3.fromRGB(255,255,255)
                end
            else
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then local box = hrp:FindFirstChild("SolyankaBox"); if box then box:Destroy() end end
            end
        end
    end
end

-- X-RAY
local xrayState = {}
local function xray_toggle(v)
    Config.WallHack.XRayEnabled = v
    if v then
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) then
                if not xrayState[obj] then xrayState[obj] = obj.Transparency end
                obj.Transparency = 0.5
            end
        end
    else
        for obj, trans in pairs(xrayState) do
            if obj and obj.Parent then obj.Transparency = trans end
        end
        xrayState = {}
    end
end

-- ===================== COMBAT =====================
-- AIMBOT
local fovCircle = nil
local function updateAimbot()
    if not Config.Combat.AimbotEnabled then return end
    local m = getMurderer()
    if not m or not m.Character then return end
    local target = m.Character:FindFirstChild(Config.Combat.AimPart or "Head") or m.Character:FindFirstChild("HumanoidRootPart")
    if target then
        local cam = Camera
        local targetPos = target.Position
        if Config.Combat.AimFOVEnabled then
            if not fovCircle and Drawing then
                fovCircle = Drawing.new("Circle")
                fovCircle.Thickness = 1.5; fovCircle.NumSides = 32; fovCircle.Filled = false
            end
            if fovCircle then
                fovCircle.Position = Vector2.new(cam.ViewportSize.X/2, cam.ViewportSize.Y/2)
                fovCircle.Radius = Config.Combat.FOVSize or 100
                fovCircle.Color = Color3.fromRGB(0,255,0)
                fovCircle.Visible = true
            end
            local vp = cam:WorldToViewportPoint(targetPos)
            if vp and (Vector2.new(vp.X - cam.ViewportSize.X/2, vp.Y - cam.ViewportSize.Y/2)).Magnitude < (Config.Combat.FOVSize or 100) then
                cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, targetPos), Config.Combat.AimSmoothness or 0.5)
            end
        else
            cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, targetPos), Config.Combat.AimSmoothness or 0.5)
        end
    end
end

-- AUTO SHOOT
local lastShoot = 0
local function shootMurderer()
    local m = getMurderer()
    if not m or not m.Character then return end
    local char = LocalPlayer.Character
    local bp = LocalPlayer:FindFirstChild("Backpack")
    local gun = char and (char:FindFirstChild("Gun") or char:FindFirstChild("Revolver")) or (bp and (bp:FindFirstChild("Gun") or bp:FindFirstChild("Revolver")))
    if not gun then return end
    if gun.Parent == bp then char.Humanoid:EquipTool(gun); task.wait(0.05) end
    local target = m.Character:FindFirstChild("HumanoidRootPart")
    if target then
        local shoot = gun:FindFirstChild("Shoot") or gun:FindFirstChild("Fire")
        if shoot and shoot:IsA("RemoteEvent") then
            local origin = char.HumanoidRootPart and char.HumanoidRootPart.CFrame or char:GetPivot()
            shoot:FireServer(origin, CFrame.new(target.Position))
        else
            VirtualInputManager:SendMouseButtonEvent(0,0,0,true,game,1)
            task.wait(0.02)
            VirtualInputManager:SendMouseButtonEvent(0,0,0,false,game,1)
        end
        lastShoot = tick()
    end
end

-- KILL AURA
local function killAura()
    if not Config.Combat.KillAuraEnabled then return end
    local char = LocalPlayer.Character
    local bp = LocalPlayer:FindFirstChild("Backpack")
    local knife = char and char:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife"))
    if not knife or not char or not char:FindFirstChild("HumanoidRootPart") then return end
    if knife.Parent == bp then char.Humanoid:EquipTool(knife) end
    local targets = Config.Combat.KillAuraTargets or {Murderer = true}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local dist = (char.HumanoidRootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude
                if dist <= (Config.Combat.KillAuraRange or 25) then
                    local m, s, h = getMurderer(), getSheriff(), getHero()
                    if (p == m and targets.Murderer) or (p == s and targets.Sheriff) or (p == h and targets.Hero) or (p ~= m and p ~= s and p ~= h and targets.Innocent) then
                        knife:Activate()
                        local targetPart = p.Character:FindFirstChild("HumanoidRootPart") or p.Character:FindFirstChild("Torso") or p.Character:FindFirstChild("UpperTorso")
                        if targetPart then
                            pcall(function() firetouchinterest(targetPart, knife.Handle, 0); firetouchinterest(targetPart, knife.Handle, 1) end)
                        end
                    end
                end
            end
        end
    end
end

-- FLING
local flingActive = false
local function flingPlayer(target)
    if flingActive then return end
    flingActive = true
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local tChar = target.Character
    local tHrp = tChar and tChar:FindFirstChild("HumanoidRootPart")
    if not hrp or not tHrp or not hum then flingActive = false return end
    local original = hrp.CFrame
    for i = 1, 40 do
        if not Config.Combat.FlingMurderer and not Config.Combat.FlingSheriff and not Config.Combat.FlingHero and not Config.Combat.FlingAll then break end
        hrp.CFrame = tHrp.CFrame * CFrame.new(0, 1.5 + i * 0.5, 0)
        hrp.Velocity = Vector3.new(9e6, 9e6 * 10, 9e6)
        if Config.Combat.FlingSpinning then hrp.RotVelocity = Vector3.new(9e7, 9e7, 9e7) end
        task.wait()
    end
    hrp.CFrame = original
    flingActive = false
end

-- INFINITE JUMP
local jumpConn = nil
local function infiniteJump_toggle(v)
    Config.Combat.InfiniteJumpEnabled = v
    if jumpConn then jumpConn:Disconnect(); jumpConn = nil end
    if v then
        jumpConn = addConnection(UserInputService.JumpRequest:Connect(function()
            if Config.Combat.InfiniteJumpEnabled then
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState("Jumping") end
            end
        end))
    end
end

-- PLAYER SPEED
local function updatePlayerSpeed()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        if Config.Combat.PlayerSpeedEnabled then hum.WalkSpeed = Config.Combat.WalkSpeed or 30 else hum.WalkSpeed = 16 end
        hum.JumpPower = Config.Combat.JumpPower or 50
    end
end

-- NOCLIP
local function noclip_update()
    if Config.Combat.NoclipEnabled then
        local char = LocalPlayer.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end
end

-- INVISIBILITY
local function invis_toggle(v)
    Config.Combat.InvisEnabled = v
    local char = LocalPlayer.Character
    if not char then return end
    if v then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.LocalTransparencyModifier = 1 end
        end
    else
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.LocalTransparencyModifier = 0 end
        end
    end
end

-- AUTO DODGE
local lastDodge = 0
local function autoDodge()
    if not Config.Combat.AutoDodgeEnabled then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    for _, obj in ipairs(workspace:GetChildren()) do
        if obj.Name == "ThrownKnife" and obj:IsA("BasePart") then
            local dist = (hrp.Position - obj.Position).Magnitude
            if dist < 22 and tick() - lastDodge > 0.6 then
                lastDodge = tick()
                local target = hrp.CFrame + hrp.CFrame.RightVector * (Config.Combat.DodgeDistance or 14)
                local wasAnchored = hrp.Anchored
                hrp.Anchored = true
                hrp.CFrame = target
                char:PivotTo(target)
                task.wait(0.04)
                hrp.Anchored = wasAnchored
                break
            end
        end
    end
end

-- ===================== AUTOFARM =====================
-- AUTO COLLECT COINS
local function autoFarmCoins()
    if not Config.AutoFarm.CoinsEnabled then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local coins = {}
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and (obj.Name == "Coin_Highlight" or obj.Name == "CoinContainer" or obj.Name == "Coin") then
            table.insert(coins, obj)
        end
    end
    if #coins == 0 then return end
    local nearest, minDist = nil, math.huge
    for _, coin in ipairs(coins) do
        local dist = (coin.Position - hrp.Position).Magnitude
        if dist < minDist then minDist = dist; nearest = coin end
    end
    if nearest then
        if Config.AutoFarm.FarmMode == "Tween" then
            local tween = TweenService:Create(hrp, TweenInfo.new(minDist / (Config.AutoFarm.FarmSpeed or 35)), {CFrame = nearest.CFrame * CFrame.new(0, 0, 0)})
            tween:Play()
            task.wait(minDist / (Config.AutoFarm.FarmSpeed or 35) + 0.1)
        else
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = Config.AutoFarm.FarmSpeed or 35; hum:MoveTo(nearest.Position) end
            task.wait(1)
        end
    end
end

-- AUTO KILL ALL
local function autoKillAll()
    if not Config.AutoFarm.AutoKillEnabled then return end
    local char = LocalPlayer.Character
    local bp = LocalPlayer:FindFirstChild("Backpack")
    local knife = char and char:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife"))
    if not knife then return end
    if knife.Parent == bp then char.Humanoid:EquipTool(knife) end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                safeTeleport(p.Character.HumanoidRootPart.CFrame * CFrame.new(0,0,1.5))
                task.wait(Config.AutoFarm.KillDelay or 0.5)
                knife:Activate()
                local target = p.Character:FindFirstChild("HumanoidRootPart") or p.Character:FindFirstChild("Torso")
                if target then pcall(function() firetouchinterest(target, knife.Handle, 0); firetouchinterest(target, knife.Handle, 1) end) end
                task.wait(0.1)
            end
        end
    end
end

-- EMOTE SPAM
local function emoteSpam()
    if not Config.AutoFarm.EmoteSpamEnabled then return end
    local playEmote = ReplicatedStorage:FindFirstChild("PlayEmote")
    if playEmote and playEmote:IsA("RemoteEvent") then
        playEmote:FireServer("zen")
        task.wait(Config.AutoFarm.EmoteDelay or 0.2)
        playEmote:FireServer("sit")
    end
end

-- AUTO KNIFE THROW
local function autoKnifeThrow()
    if not Config.AutoFarm.AutoThrowEnabled then return end
    local char = LocalPlayer.Character
    local bp = LocalPlayer:FindFirstChild("Backpack")
    local knife = char and char:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife"))
    if not knife then return end
    local target
    if Config.AutoFarm.TargetPriority == "Closest" then
        local minDist = math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local dist = (char.HumanoidRootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude
                if dist < minDist then minDist = dist; target = p end
            end
        end
    elseif Config.AutoFarm.TargetPriority == "Sheriff" then target = getSheriff()
    else target = getMurderer() end
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        local throw = knife:FindFirstChild("Throw") or knife:FindFirstChild("KnifeThrown")
        if throw and throw:IsA("RemoteEvent") then
            throw:FireServer(CFrame.new(char.HumanoidRootPart.Position, target.Character.HumanoidRootPart.Position), CFrame.new(target.Character.HumanoidRootPart.Position))
        end
    end
end

-- AUTO GRAB GUN
local grabbing = false
local function autoGrabGun()
    if not Config.AutoFarm.AutoGrabEnabled or grabbing then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local bp = LocalPlayer:FindFirstChild("Backpack")
    if (char and (char:FindFirstChild("Gun") or char:FindFirstChild("Revolver"))) or (bp and (bp:FindFirstChild("Gun") or bp:FindFirstChild("Revolver"))) then return end
    local gunDrop = workspace:FindFirstChild("GunDrop", true) or workspace:FindFirstChild("DroppedGun", true)
    if not gunDrop then return end
    grabbing = true
    local original = hrp.CFrame
    if Config.AutoFarm.GrabMode == "Teleport" then
        hrp.CFrame = gunDrop.CFrame * CFrame.new(0,-1,0)
        if firetouchinterest then pcall(function() firetouchinterest(hrp, gunDrop, 0); firetouchinterest(hrp, gunDrop, 1) end) end
        task.wait(0.15)
        hrp.CFrame = original
    else
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum:MoveTo(gunDrop.Position) end
        task.wait(1)
    end
    grabbing = false
end

-- ===================== MISC =====================
-- TELEPORTS
local function tpLobby()
    local lobby = workspace:FindFirstChild("Lobby")
    local spawn = lobby and (lobby:FindFirstChild("Spawn", true) or lobby:FindFirstChildOfClass("SpawnLocation", true))
    if spawn then safeTeleport(spawn:IsA("Model") and spawn:GetPivot() or spawn.CFrame * CFrame.new(0,3,0))
    else safeTeleport(CFrame.new(6.0, 505.2, -35.0)) end
end
local function tpMap() safeTeleport(CFrame.new(12.0, 291.7, 9040.0)) end
local function tpMurderer() local m = getMurderer(); if m and m.Character and m.Character:FindFirstChild("HumanoidRootPart") then safeTeleport(m.Character.HumanoidRootPart.CFrame * CFrame.new(0,3,0)) end end
local function tpSheriff() local s = getSheriff(); if s and s.Character and s.Character:FindFirstChild("HumanoidRootPart") then safeTeleport(s.Character.HumanoidRootPart.CFrame * CFrame.new(0,3,0)) end end

-- HITBOX EXPANDER
local hitboxState = {}
local function hitbox_toggle(v)
    Config.Misc.HitboxEnabled = v
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                if v then
                    if not hitboxState[hrp] then hitboxState[hrp] = hrp.Size end
                    hrp.Size = Vector3.new(Config.Misc.HitboxSize or 5, Config.Misc.HitboxSize or 5, Config.Misc.HitboxSize or 5)
                else
                    if hitboxState[hrp] then hrp.Size = hitboxState[hrp]; hitboxState[hrp] = nil end
                end
            end
        end
    end
end

-- ===================== UI =====================
local UI = {}

-- MAIN TAB
local MainGroup = MainTab:AddLeftGroupbox(T("Main"))
MainGroup:AddLabel(T("Info"))
MainGroup:AddDivider()
UI.Language = MainGroup:AddDropdown(T("Language"), {
    Values = {"Русский", "English"},
    Default = currentLang == "ru" and "Русский" or "English",
    Callback = function(v)
        currentLang = v == "Русский" and "ru" or "en"
        Config.Language = currentLang
        saveConfig()
        WindUI:Notify({Title = "Language", Content = "Restarting...", Icon = "globe", Duration = 2})
        task.wait(1)
        pcall(getgenv().SolyankaPaste_Cleanup)
        task.spawn(function() loadstring(game:HttpGet("https://pastebin.com/raw/..."))() end)
    end,
})
MainGroup:AddDivider()
MainGroup:AddButton(T("Unload"), function() pcall(getgenv().SolyankaPaste_Cleanup); Window:Destroy() end)
MainGroup:AddButton(T("Discord"), function() if setclipboard then setclipboard("https://discord.gg/3KjWyZ6uBu"); WindUI:Notify({Title=T("Discord"), Content=T("Copied"), Icon="check", Duration=2}) end end)

-- VISUALS TAB
local HatGroup = VisualsTab:AddLeftGroupbox(T("ChineseHat"))
UI.HatEnabled = HatGroup:AddToggle(T("Enable"), {Default = false, Callback = hat_toggle})
UI.HatRainbow = HatGroup:AddToggle(T("Rainbow"), {Default = false, Callback = function(v) Config.Visuals.HatRainbow = v end})
UI.HatTransparency = HatGroup:AddSlider(T("Transparency"), {Default = 0.3, Min = 0, Max = 1, Step = 0.05, Callback = function(v) Config.Visuals.HatTransparency = v end})
UI.HatRadius = HatGroup:AddSlider(T("Radius"), {Default = 2.4, Min = 0.5, Max = 10, Step = 0.1, Callback = function(v) Config.Visuals.HatRadius = v end})
UI.HatHeight = HatGroup:AddSlider(T("Height"), {Default = 1.6, Min = 0.5, Max = 5, Step = 0.1, Callback = function(v) Config.Visuals.HatHeight = v end})
UI.HatColor = HatGroup:AddColorPicker(T("Color"), {Default = Color3.fromRGB(200,180,255), Callback = function(v) Config.Visuals.HatColor = v end})
UI.HatThroughWalls = HatGroup:AddToggle(T("ThroughWalls"), {Default = false, Callback = function(v) Config.Visuals.HatThroughWalls = v end})

local TrailGroup = VisualsTab:AddLeftGroupbox(T("Trail"))
UI.TrailEnabled = TrailGroup:AddToggle(T("Enable"), {Default = false, Callback = trail_toggle})
UI.TrailRainbow = TrailGroup:AddToggle(T("Rainbow"), {Default = false, Callback = function(v) Config.Visuals.TrailRainbow = v end})
UI.TrailGradient = TrailGroup:AddToggle(T("Gradient"), {Default = false, Callback = function(v) Config.Visuals.TrailGradient = v end})
UI.TrailLifetime = TrailGroup:AddSlider(T("Lifetime"), {Default = 0.5, Min = 0.1, Max = 3, Step = 0.1, Callback = function(v) Config.Visuals.TrailLifetime = v end})
UI.TrailColor = TrailGroup:AddColorPicker(T("Color"), {Default = Color3.fromRGB(200,180,255), Callback = function(v) Config.Visuals.TrailColor = v end})

local FFGroup = VisualsTab:AddRightGroupbox(T("ForceField"))
UI.FFEnabled = FFGroup:AddToggle(T("Enable"), {Default = false, Callback = ff_toggle})
UI.FFRainbow = FFGroup:AddToggle(T("Rainbow"), {Default = false, Callback = function(v) Config.Visuals.FFRainbow = v end})
UI.FFColor = FFGroup:AddColorPicker(T("Color"), {Default = Color3.fromRGB(150,150,180), Callback = function(v) Config.Visuals.FFColor = v end})

local AuraGroup = VisualsTab:AddRightGroupbox(T("AuraTrailer"))
UI.AuraTrailerEnabled = AuraGroup:AddToggle(T("Enable"), {Default = false, Callback = auraTrailer_toggle})
UI.AuraTrailerColor = AuraGroup:AddColorPicker(T("Color"), {Default = Color3.fromRGB(255,150,200), Callback = function(v) Config.Visuals.AuraTrailerColor = v end})
UI.AuraTrailerLifetime = AuraGroup:AddSlider(T("Lifetime"), {Default = 0.5, Min = 0.1, Max = 3, Step = 0.1, Callback = function(v) Config.Visuals.AuraTrailerLifetime = v end})

local ClassicAuraGroup = VisualsTab:AddRightGroupbox(T("ClassicAura"))
UI.ClassicAuraEnabled = ClassicAuraGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.Visuals.ClassicAuraEnabled = v end})
local AuraModels = {"Godly", "Super Sayien", "North Star", "Blue Lord", "Pink Aura", "Angel Wing", "Sweet Heart", "Ethereal Aura"}
UI.ClassicAuraSelection = ClassicAuraGroup:AddDropdown(T("Style"), {Values = AuraModels, Multi = true, Default = {}, Callback = function(v) Config.Visuals.ClassicAuraSelection = v end})

local ParticleAuraGroup = VisualsTab:AddLeftGroupbox(T("ParticleAura"))
UI.ParticleAuraEnabled = ParticleAuraGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.Visuals.ParticleAuraEnabled = v end})
UI.ParticleAuraColor = ParticleAuraGroup:AddColorPicker(T("Color"), {Default = Color3.fromRGB(133,220,255), Callback = function(v) Config.Visuals.ParticleAuraColor = v end})
local ParticleAuraNames = {"starlight", "heavenly", "ribbon", "sakura", "angel", "wind", "flow", "star", "neon"}
UI.ParticleAuraSelection = ParticleAuraGroup:AddDropdown(T("Style"), {Values = ParticleAuraNames, Multi = true, Default = {}, Callback = function(v) Config.Visuals.ParticleAuraSelection = v end})

local SkinGroup = VisualsTab:AddLeftGroupbox(T("SkinChanger"))
UI.SkinNick = SkinGroup:AddInput(T("Username"), {Default = "", Callback = function(v) Config.Visuals.SkinChangerNick = v end})
SkinGroup:AddButton(T("ApplySkin"), function() applySkin(Config.Visuals.SkinChangerNick or "") end)

local ScreenGroup = VisualsTab:AddRightGroupbox(T("ScreenEffect"))
UI.ScreenEnabled = ScreenGroup:AddToggle(T("Enable"), {Default = false, Callback = screen_toggle})
UI.ScreenIntensity = ScreenGroup:AddSlider(T("Speed"), {Default = 0.1, Min = 0, Max = 0.2, Step = 0.005, Callback = function(v) Config.Visuals.ScreenIntensity = v end})

local AnimeGroup = VisualsTab:AddRightGroupbox(T("AnimeImage"))
UI.AnimeEnabled = AnimeGroup:AddToggle(T("Enable"), {Default = false, Callback = anime_toggle})

-- WALLHACK TAB
local ESPGroup = WallHackTab:AddLeftGroupbox(T("RoleESP"))
UI.ESPEnabled = ESPGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.WallHack.ESPEnabled = v end})
UI.MurdererColor = ESPGroup:AddColorPicker(T("MurdererColor"), {Default = Color3.fromRGB(255,0,0), Callback = function(v) Config.WallHack.MurdererColor = v end})
UI.SheriffColor = ESPGroup:AddColorPicker(T("SheriffColor"), {Default = Color3.fromRGB(0,0,255), Callback = function(v) Config.WallHack.SheriffColor = v end})
UI.InnocentColor = ESPGroup:AddColorPicker(T("InnocentColor"), {Default = Color3.fromRGB(0,255,0), Callback = function(v) Config.WallHack.InnocentColor = v end})
UI.HeroColor = ESPGroup:AddColorPicker(T("HeroColor"), {Default = Color3.fromRGB(255,215,0), Callback = function(v) Config.WallHack.HeroColor = v end})

local BoxGroup = WallHackTab:AddLeftGroupbox(T("ESPBox"))
UI.BoxEnabled = BoxGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.WallHack.BoxEnabled = v end})
UI.BoxColor = BoxGroup:AddColorPicker(T("Color"), {Default = Color3.fromRGB(255,255,255), Callback = function(v) Config.WallHack.BoxColor = v end})
UI.BoxTransparency = BoxGroup:AddSlider(T("Transparency"), {Default = 0.65, Min = 0, Max = 1, Step = 0.05, Callback = function(v) Config.WallHack.BoxTransparency = v end})
UI.BoxStyle = BoxGroup:AddDropdown(T("BoxStyle"), {Values = {T("EspBoxSolid"), T("EspBoxOutline"), T("EspBoxGlow")}, Default = "Solid", Callback = function(v) Config.WallHack.BoxStyle = v end})

local TracersGroup = WallHackTab:AddRightGroupbox(T("ESPTracers"))
UI.TracersEnabled = TracersGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.WallHack.TracersEnabled = v end})
UI.TracersColor = TracersGroup:AddColorPicker(T("Color"), {Default = Color3.fromRGB(255,255,255), Callback = function(v) Config.WallHack.TracersColor = v end})
UI.TracersThick = TracersGroup:AddSlider(T("EspTracersThick"), {Default = 1.5, Min = 0.5, Max = 5, Step = 0.5, Callback = function(v) Config.WallHack.TracersThick = v end})

local SkeletonGroup = WallHackTab:AddRightGroupbox(T("ESPSkeleton"))
UI.SkeletonEnabled = SkeletonGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.WallHack.SkeletonEnabled = v end})
UI.SkeletonColor = SkeletonGroup:AddColorPicker(T("Color"), {Default = Color3.fromRGB(255,255,255), Callback = function(v) Config.WallHack.SkeletonColor = v end})

local GunGroup = WallHackTab:AddLeftGroupbox(T("ESPGun"))
UI.GunESPEnabled = GunGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.WallHack.GunESPEnabled = v end})
UI.GunESPColor = GunGroup:AddColorPicker(T("Color"), {Default = Color3.fromRGB(0,255,100), Callback = function(v) Config.WallHack.GunESPColor = v end})

local TrapGroup = WallHackTab:AddLeftGroupbox(T("ESPTraps"))
UI.TrapESPEnabled = TrapGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.WallHack.TrapESPEnabled = v end})
UI.TrapESPColor = TrapGroup:AddColorPicker(T("Color"), {Default = Color3.fromRGB(255,0,255), Callback = function(v) Config.WallHack.TrapESPColor = v end})

local XRayGroup = WallHackTab:AddRightGroupbox(T("XRay"))
UI.XRayEnabled = XRayGroup:AddToggle(T("Enable"), {Default = false, Callback = xray_toggle})
UI.XRayTransparency = XRayGroup:AddSlider(T("XRayTrans"), {Default = 0.5, Min = 0, Max = 1, Step = 0.05, Callback = function(v) Config.WallHack.XRayTransparency = v end})

local NameGroup = WallHackTab:AddRightGroupbox(T("NameESP"))
UI.NameESPEnabled = NameGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.WallHack.NameESPEnabled = v end})
UI.NameESPColor = NameGroup:AddColorPicker(T("Color"), {Default = Color3.fromRGB(255,255,255), Callback = function(v) Config.WallHack.NameESPColor = v end})
UI.NameESPDistance = NameGroup:AddToggle(T("ShowDistance"), {Default = false, Callback = function(v) Config.WallHack.NameESPDistance = v end})

-- COMBAT TAB
local AimGroup = CombatTab:AddLeftGroupbox(T("Aimbot"))
UI.AimbotEnabled = AimGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.Combat.AimbotEnabled = v end})
UI.AimFOVEnabled = AimGroup:AddToggle(T("AimFOV"), {Default = false, Callback = function(v) Config.Combat.AimFOVEnabled = v end})
UI.FOVSize = AimGroup:AddSlider(T("FOVSize"), {Default = 100, Min = 20, Max = 300, Step = 5, Callback = function(v) Config.Combat.FOVSize = v end})
UI.AimSmoothness = AimGroup:AddSlider(T("Smoothness"), {Default = 0.5, Min = 0, Max = 1, Step = 0.05, Callback = function(v) Config.Combat.AimSmoothness = v end})
UI.AimPart = AimGroup:AddDropdown(T("AimPart"), {Values = {"Head", "HumanoidRootPart", "Torso", "UpperTorso"}, Default = "Head", Callback = function(v) Config.Combat.AimPart = v end})

local ShootGroup = CombatTab:AddLeftGroupbox(T("AutoShoot"))
UI.AutoShootEnabled = ShootGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.Combat.AutoShootEnabled = v end})
UI.SilentAimEnabled = ShootGroup:AddToggle(T("SilentAim"), {Default = false, Callback = function(v) Config.Combat.SilentAimEnabled = v end})
UI.WallbangEnabled = ShootGroup:AddToggle(T("Wallbang"), {Default = false, Callback = function(v) Config.Combat.WallbangEnabled = v end})
UI.ShootDelay = ShootGroup:AddSlider(T("ShootDelay"), {Default = 0.1, Min = 0.01, Max = 1, Step = 0.01, Callback = function(v) Config.Combat.ShootDelay = v end})
ShootGroup:AddButton(T("ButtonShoot"), function() shootMurderer() end)

local KillAuraGroup = CombatTab:AddRightGroupbox(T("KillAura"))
UI.KillAuraEnabled = KillAuraGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.Combat.KillAuraEnabled = v end})
UI.KillAuraRange = KillAuraGroup:AddSlider(T("KillAuraRange"), {Default = 25, Min = 5, Max = 50, Step = 1, Callback = function(v) Config.Combat.KillAuraRange = v end})
UI.KillAuraTargets = KillAuraGroup:AddDropdown(T("KillAuraTargets"), {Values = {"Murderer", "Sheriff", "Hero", "Innocent"}, Multi = true, Default = {"Murderer"}, Callback = function(v)
    Config.Combat.KillAuraTargets = {Murderer = false, Sheriff = false, Hero = false, Innocent = false}
    for _, t in ipairs(v) do if t == "Murderer" then Config.Combat.KillAuraTargets.Murderer = true elseif t == "Sheriff" then Config.Combat.KillAuraTargets.Sheriff = true elseif t == "Hero" then Config.Combat.KillAuraTargets.Hero = true elseif t == "Innocent" then Config.Combat.KillAuraTargets.Innocent = true end end
end})

local FlingGroup = CombatTab:AddRightGroupbox(T("Fling"))
UI.FlingMurderer = FlingGroup:AddToggle(T("FlingMurderer"), {Default = false, Callback = function(v) Config.Combat.FlingMurderer = v end})
UI.FlingSheriff = FlingGroup:AddToggle(T("FlingSheriff"), {Default = false, Callback = function(v) Config.Combat.FlingSheriff = v end})
UI.FlingHero = FlingGroup:AddToggle(T("FlingHero"), {Default = false, Callback = function(v) Config.Combat.FlingHero = v end})
UI.FlingAll = FlingGroup:AddToggle(T("FlingAll"), {Default = false, Callback = function(v) Config.Combat.FlingAll = v end})
UI.FlingPower = FlingGroup:AddSlider(T("FlingPower"), {Default = 1, Min = 0.5, Max = 3, Step = 0.1, Callback = function(v) Config.Combat.FlingPower = v end})
UI.FlingSpinning = FlingGroup:AddToggle(T("FlingSpinning"), {Default = true, Callback = function(v) Config.Combat.FlingSpinning = v end})
FlingGroup:AddButton(T("FlingMurderer"), function() local m = getMurderer(); if m then flingPlayer(m) end end)
FlingGroup:AddButton(T("FlingSheriff"), function() local s = getSheriff(); if s then flingPlayer(s) end end)
FlingGroup:AddButton(T("FlingHero"), function() local h = getHero(); if h then flingPlayer(h) end end)

local MiscGroup = CombatTab:AddLeftGroupbox("Misc")
UI.AutoDodgeEnabled = MiscGroup:AddToggle(T("AutoDodge"), {Default = false, Callback = function(v) Config.Combat.AutoDodgeEnabled = v end})
UI.DodgeDistance = MiscGroup:AddSlider(T("DodgeDistance"), {Default = 14, Min = 5, Max = 25, Step = 1, Callback = function(v) Config.Combat.DodgeDistance = v end})
UI.InfiniteJumpEnabled = MiscGroup:AddToggle(T("InfiniteJump"), {Default = false, Callback = infiniteJump_toggle})
UI.PlayerSpeedEnabled = MiscGroup:AddToggle(T("PlayerSpeed"), {Default = false, Callback = function(v) Config.Combat.PlayerSpeedEnabled = v end})
UI.WalkSpeed = MiscGroup:AddSlider(T("WalkSpeed"), {Default = 30, Min = 16, Max = 100, Step = 1, Callback = function(v) Config.Combat.WalkSpeed = v end})
UI.JumpPower = MiscGroup:AddSlider(T("JumpPower"), {Default = 70, Min = 40, Max = 200, Step = 5, Callback = function(v) Config.Combat.JumpPower = v end})
UI.NoclipEnabled = MiscGroup:AddToggle(T("Noclip"), {Default = false, Callback = function(v) Config.Combat.NoclipEnabled = v end})
UI.AntiFlingEnabled = MiscGroup:AddToggle(T("AntiFling"), {Default = false, Callback = function(v) Config.Combat.AntiFlingEnabled = v end})
UI.InvisEnabled = MiscGroup:AddToggle(T("Invisibility"), {Default = false, Callback = invis_toggle})

-- AUTOFARM TAB
local CoinGroup = AutoFarmTab:AddLeftGroupbox(T("AutoCollectCoins"))
UI.CoinsEnabled = CoinGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.AutoFarm.CoinsEnabled = v end})
UI.FarmMode = CoinGroup:AddDropdown(T("FarmMode"), {Values = {"Tween", "Walk"}, Default = "Tween", Callback = function(v) Config.AutoFarm.FarmMode = v end})
UI.FarmSpeed = CoinGroup:AddSlider(T("FarmSpeed"), {Default = 35, Min = 10, Max = 60, Step = 1, Callback = function(v) Config.AutoFarm.FarmSpeed = v end})

local KillGroup = AutoFarmTab:AddLeftGroupbox(T("AutoFarmKill"))
UI.AutoKillEnabled = KillGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.AutoFarm.AutoKillEnabled = v end})
UI.KillDelay = KillGroup:AddSlider(T("KillDelay"), {Default = 0.5, Min = 0.1, Max = 2, Step = 0.05, Callback = function(v) Config.AutoFarm.KillDelay = v end})

local EmoteGroup = AutoFarmTab:AddRightGroupbox(T("EmoteSpam"))
UI.EmoteSpamEnabled = EmoteGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.AutoFarm.EmoteSpamEnabled = v end})
UI.EmoteDelay = EmoteGroup:AddSlider(T("EmoteDelay"), {Default = 0.2, Min = 0.05, Max = 1, Step = 0.05, Callback = function(v) Config.AutoFarm.EmoteDelay = v end})

local ThrowGroup = AutoFarmTab:AddRightGroupbox(T("AutoKnifeThrow"))
UI.AutoThrowEnabled = ThrowGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.AutoFarm.AutoThrowEnabled = v end})
UI.TargetPriority = ThrowGroup:AddDropdown(T("TargetPriority"), {Values = {"Closest", "Sheriff", "Murderer"}, Default = "Closest", Callback = function(v) Config.AutoFarm.TargetPriority = v end})

local GrabGroup = AutoFarmTab:AddLeftGroupbox(T("AutoGrabGun"))
UI.AutoGrabEnabled = GrabGroup:AddToggle(T("Enable"), {Default = false, Callback = function(v) Config.AutoFarm.AutoGrabEnabled = v end})
UI.GrabMode = GrabGroup:AddDropdown(T("GrabMode"), {Values = {"Teleport", "Walk"}, Default = "Teleport", Callback = function(v) Config.AutoFarm.GrabMode = v end})

-- MISC TAB
local TeleportGroup = MiscTab:AddLeftGroupbox(T("Teleports"))
TeleportGroup:AddButton(T("TeleportLobby"), tpLobby)
TeleportGroup:AddButton(T("TeleportMap"), tpMap)
TeleportGroup:AddButton(T("TeleportMurderer"), tpMurderer)
TeleportGroup:AddButton(T("TeleportSheriff"), tpSheriff)

local HitboxGroup = MiscTab:AddLeftGroupbox(T("Hitbox"))
UI.HitboxEnabled = HitboxGroup:AddToggle(T("Enable"), {Default = false, Callback = hitbox_toggle})
UI.HitboxSize = HitboxGroup:AddSlider(T("HitboxSize"), {Default = 5, Min = 2, Max = 20, Step = 0.5, Callback = function(v) Config.Misc.HitboxSize = v end})
HitboxGroup:AddButton(T("HitboxDefault"), function() hitbox_toggle(false) end)

local SkyboxGroup = MiscTab:AddRightGroupbox(T("Skybox"))
local SkyboxAssets = {"HD", "Snow", "Space", "Sunset", "Minecraft", "Roblox Default"}
local SkyboxData = {
    HD = {Bk="http://www.roblox.com/asset/?id=16553658937", Dn="http://www.roblox.com/asset/?id=16553660713", Ft="http://www.roblox.com/asset/?id=16553662144", Lf="http://www.roblox.com/asset/?id=16553664042", Rt="http://www.roblox.com/asset/?id=16553665766", Up="http://www.roblox.com/asset/?id=16553667750"},
    Snow = {Bk="http://www.roblox.com/asset/?id=155657655", Dn="http://www.roblox.com/asset/?id=155674246", Ft="http://www.roblox.com/asset/?id=155657609", Lf="http://www.roblox.com/asset/?id=155657671", Rt="http://www.roblox.com/asset/?id=155657619", Up="http://www.roblox.com/asset/?id=155674931"},
    Space = {Bk="http://www.roblox.com/asset/?id=166509999", Dn="http://www.roblox.com/asset/?id=166510057", Ft="http://www.roblox.com/asset/?id=166510116", Lf="http://www.roblox.com/asset/?id=166510092", Rt="http://www.roblox.com/asset/?id=166510131", Up="http://www.roblox.com/asset/?id=166510114"},
    Sunset = {Bk="rbxassetid://600830446", Dn="rbxassetid://600831635", Ft="rbxassetid://600832720", Lf="rbxassetid://600886090", Rt="rbxassetid://600833862", Up="rbxassetid://600835177"},
    Minecraft = {Bk="rbxassetid://8735166756", Dn="http://www.roblox.com/asset/?id=8735166707", Ft="http://www.roblox.com/asset/?id=8735231668", Lf="http://www.roblox.com/asset/?id=8735166755", Rt="http://www.roblox.com/asset/?id=8735166751", Up="http://www.roblox.com/asset/?id=8735166729"},
    ["Roblox Default"] = {Bk="rbxasset://textures/sky/sky512_bk.tex", Dn="rbxasset://textures/sky/sky512_dn.tex", Ft="rbxasset://textures/sky/sky512_ft.tex", Lf="rbxasset://textures/sky/sky512_lf.tex", Rt="rbxasset://textures/sky/sky512_rt.tex", Up="rbxasset://textures/sky/sky512_up.tex"},
}
UI.SkyboxSelection = SkyboxGroup:AddDropdown(T("Style"), {Values = SkyboxAssets, Default = "HD", Callback = function(v)
    local sb = SkyboxData[v]
    if sb then
        local sky = Lighting:FindFirstChildOfClass("Sky") or Instance.new("Sky", Lighting)
        sky.SkyboxBk, sky.SkyboxDn, sky.SkyboxFt, sky.SkyboxLf, sky.SkyboxRt, sky.SkyboxUp = sb.Bk, sb.Dn, sb.Ft, sb.Lf, sb.Rt, sb.Up
        Config.Misc.Skybox = v
    end
end})

local RadioGroup = MiscTab:AddRightGroupbox(T("Radio"))
UI.RadioID = RadioGroup:AddInput(T("RadioID"), {Default = "", Callback = function(v) Config.Misc.RadioID = v end})
RadioGroup:AddButton(T("RadioPlay"), function()
    local id = Config.Misc.RadioID or ""
    if id ~= "" then
        local sound = Instance.new("Sound")
        sound.SoundId = "rbxassetid://" .. id
        sound.Volume = Config.Misc.RadioVolume or 2
        sound.Looped = Config.Misc.RadioLoop or false
        sound.Parent = LocalPlayer.Character or LocalPlayer
        sound:Play()
        task.delay(sound.TimeLength or 10, function() sound:Destroy() end)
    end
end)
RadioGroup:AddButton(T("RadioStop"), function()
    for _, s in ipairs(LocalPlayer:GetDescendants()) do if s:IsA("Sound") then s:Stop(); s:Destroy() end end
end)
UI.RadioVolume = RadioGroup:AddSlider(T("RadioVolume"), {Default = 2, Min = 0, Max = 10, Step = 0.5, Callback = function(v) Config.Misc.RadioVolume = v end})
UI.RadioLoop = RadioGroup:AddToggle(T("RadioLoop"), {Default = false, Callback = function(v) Config.Misc.RadioLoop = v end})

-- SETTINGS TAB
local SaveGroup = SettingsTab:AddLeftGroupbox(T("Settings"))
SaveGroup:AddButton(T("Save"), function() saveConfig(); WindUI:Notify({Title=T("Success"), Content=T("Saved"), Icon="check", Duration=2}) end)
SaveGroup:AddButton(T("Load"), function() loadConfig(); WindUI:Notify({Title=T("Success"), Content=T("Loaded"), Icon="check", Duration=2}) end)
SaveGroup:AddButton(T("Reset"), function()
    Config.Visuals = {}
    Config.WallHack = {}
    Config.Combat = {}
    Config.AutoFarm = {}
    Config.Misc = {}
    saveConfig()
    WindUI:Notify({Title=T("Success"), Content=T("Reset"), Icon="check", Duration=2})
end)

-- ===================== БЭКГРАУНД ЦИКЛЫ =====================
addConnection(RunService.Heartbeat:Connect(function()
    pcall(function()
        if Config.Visuals.HatEnabled then
            for char, hat in pairs(hatParts) do
                if hat and hat.Parent and char == LocalPlayer.Character then
                    if Config.Visuals.HatRainbow then hat.Color = Color3.fromHSV(tick()%5/5,1,1) end
                    if Config.Visuals.HatThroughWalls then hat.LocalTransparencyModifier = 0 else hat.LocalTransparencyModifier = 1 end
                end
            end
        end
        if Config.Visuals.FFEnabled then
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") and part.Material == Enum.Material.ForceField then
                    if Config.Visuals.FFRainbow then part.Color = Color3.fromHSV(tick()%5/5,1,1) end
                end
            end
        end
        if Config.Combat.PlayerSpeedEnabled or Config.Combat.JumpPower then updatePlayerSpeed() end
        if Config.Combat.NoclipEnabled then noclip_update() end
        if Config.Combat.KillAuraEnabled then killAura() end
        if Config.Combat.AutoDodgeEnabled then autoDodge() end
        if Config.Combat.AutoShootEnabled and tick() - lastShoot > Config.Combat.ShootDelay then shootMurderer() end
        if Config.AutoFarm.CoinsEnabled then autoFarmCoins() end
        if Config.AutoFarm.EmoteSpamEnabled then emoteSpam() end
        if Config.AutoFarm.AutoThrowEnabled then autoKnifeThrow() end
        if Config.AutoFarm.AutoGrabEnabled then autoGrabGun() end
        updateESP()
    end)
end))

addBind("SolyankaAimbot", Enum.RenderPriority.Camera.Value + 1, function() if Config.Combat.AimbotEnabled then updateAimbot() end end)

-- ===================== СОБЫТИЯ =====================
addConnection(LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if Config.Visuals.HatEnabled then hat_add(char) end
    if Config.Visuals.TrailEnabled then trail_add(char) end
    if Config.Visuals.FFEnabled then ff_apply(char) end
    if Config.Visuals.AuraTrailerEnabled then auraTrailer_toggle(true) end
    if Config.Combat.InvisEnabled then invis_toggle(true) end
    if Config.Visuals.AnimeEnabled then anime_toggle(true) end
end))

-- ===================== ЗАГРУЗКА =====================
task.spawn(function()
    task.wait(0.5)
    setToggle(UI.HatEnabled, false)
    setToggle(UI.TrailEnabled, false)
    setToggle(UI.FFEnabled, false)
    setToggle(UI.AuraTrailerEnabled, false)
    setToggle(UI.ESPEnabled, false)
    setToggle(UI.BoxEnabled, false)
    setToggle(UI.TracersEnabled, false)
    setToggle(UI.AimbotEnabled, false)
    setToggle(UI.AutoShootEnabled, false)
    setToggle(UI.KillAuraEnabled, false)
    setToggle(UI.NoclipEnabled, false)
    setToggle(UI.CoinsEnabled, false)
    setToggle(UI.AutoGrabEnabled, false)
end)

WindUI:Notify({Title = "SolyankaPaste", Content = "Loaded successfully!", Icon = "sparkles", Duration = 3})
print("✅ SolyankaPaste HUB v3.0 FULL 
