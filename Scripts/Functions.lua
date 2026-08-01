--========================================================--
-- ProjectDelta
-- Functions Module
-- Автор: SeregaRQ SIGMA
-- Версия: 1.0.0
--========================================================--


local Functions = {}



------------------------------------------------------------
-- Проверка загрузки
------------------------------------------------------------

Functions.Loaded = false



------------------------------------------------------------
-- Лог
------------------------------------------------------------

local function Log(Text)

    print("[Functions] " .. Text)

end




------------------------------------------------------------
-- Инициализация
------------------------------------------------------------

function Functions:Start()


    if self.Loaded then
        return
    end


    self.Loaded = true


    Log("Functions loaded!")

end




------------------------------------------------------------
-- Player функции
------------------------------------------------------------

Functions.Player = {}


function Functions.Player:Init()

    Log("Player functions ready")

end




------------------------------------------------------------
-- Combat функции
------------------------------------------------------------

Functions.Combat = {}


function Functions.Combat:Init()

    Log("Combat functions ready")

end




------------------------------------------------------------
-- Visual функции
------------------------------------------------------------

Functions.Visual = {}


-- ESP implementation: подсвечивает всех игроков (кроме локального) и показывает ник над головой.
-- Использует BillboardGui для отображения ника и Highlight/SelectionBox для подсветки.

local Players = game:GetService("Players")

function Functions.Visual:Init()

    Log("Visual functions ready")

    -- internal state
    self.ESPEnabled = false
    self._espObjects = {} -- [player] = {billboard = ..., highlight = ...}
    self._connections = {}

end


local function createBillboard(localPlayer, character, displayName)
    -- parent BillboardGui to LocalPlayer.PlayerGui so it's visible for the local client
    local success, playerGui = pcall(function()
        return Players.LocalPlayer:WaitForChild("PlayerGui")
    end)
    if not success or not playerGui then
        return nil
    end

    local head = character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
    if not head then return nil end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "XAMAM_ESP_Billboard"
    billboard.Adornee = head
    billboard.AlwaysOnTop = true
    billboard.Size = UDim2.new(0, 120, 0, 28)
    billboard.StudsOffset = Vector3.new(0, 2.5, 0)
    billboard.Parent = playerGui

    local textLabel = Instance.new("TextLabel")
    textLabel.Name = "XAMAM_ESP_Name"
    textLabel.BackgroundTransparency = 1
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.Font = Enum.Font.SourceSansBold
    textLabel.Text = displayName or "Player"
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.TextStrokeTransparency = 0.5
    textLabel.TextScaled = true
    textLabel.Parent = billboard

    return billboard
end

local function createHighlight(character)
    -- prefer Highlight (modern API). Fallback to SelectionBox if not available.
    if typeof(Instance.new("Highlight")) == "Instance" then
        local ok, highlight = pcall(function()
            local h = Instance.new("Highlight")
            h.Name = "XAMAM_ESP_Highlight"
            h.Adornee = character
            h.FillColor = Color3.fromRGB(255, 0, 0)
            h.OutlineColor = Color3.fromRGB(0, 0, 0)
            h.Parent = workspace
            h.Enabled = true
            return h
        end)
        if ok then return highlight end
    end

    -- Fallback SelectionBox on HumanoidRootPart or Head
    local part = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head")
    if part then
        local sel = Instance.new("SelectionBox")
        sel.Name = "XAMAM_ESP_Selection"
        sel.Adornee = part
        sel.Color3 = Color3.fromRGB(255, 0, 0)
        sel.LineThickness = 0.05
        sel.Parent = workspace
        return sel
    end

    return nil
end

function Functions.Visual:_createESP(player)
    if not player or not player.Character then return end
    if player == Players.LocalPlayer then return end
    if self._espObjects[player] then return end

    local displayName = player.DisplayName or player.Name
    local ok, billboard = pcall(createBillboard, Players.LocalPlayer, player.Character, displayName)
    local ok2, highlight = pcall(createHighlight, player.Character)

    self._espObjects[player] = {
        billboard = billboard,
        highlight = highlight
    }
end

function Functions.Visual:_removeESP(player)
    local obj = self._espObjects[player]
    if not obj then return end

    if obj.billboard and obj.billboard.Parent then
        obj.billboard:Destroy()
    end
    if obj.highlight and obj.highlight.Parent then
        obj.highlight:Destroy()
    end

    self._espObjects[player] = nil
end

function Functions.Visual:EnableESP()
    if self.ESPEnabled then return end
    self.ESPEnabled = true

    -- create for existing players
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character then
            pcall(function() self:_createESP(player) end)
        end
        -- listen for character added
        local cconn = player.CharacterAdded:Connect(function(char)
            if self.ESPEnabled then
                pcall(function() self:_createESP(player) end)
            end
        end)
        table.insert(self._connections, cconn)
    end

    -- listen for new players
    local pconn = Players.PlayerAdded:Connect(function(player)
        -- create when character spawns
        local charConn
        charConn = player.CharacterAdded:Connect(function(char)
            if self.ESPEnabled then
                pcall(function() self:_createESP(player) end)
            end
        end)
        table.insert(self._connections, charConn)

        -- if character already exists
        if player.Character then
            pcall(function() self:_createESP(player) end)
        end
    end)
    table.insert(self._connections, pconn)

    -- cleanup when players leave
    local rconn = Players.PlayerRemoving:Connect(function(player)
        pcall(function() self:_removeESP(player) end)
    end)
    table.insert(self._connections, rconn)

    Log("ESP enabled")
end

function Functions.Visual:DisableESP()
    if not self.ESPEnabled then return end
    self.ESPEnabled = false

    -- disconnect all connections
    for _, conn in ipairs(self._connections) do
        if conn and conn.Connected then
            conn:Disconnect()
        end
    end
    self._connections = {}

    -- remove all ESP objects
    for player, _ in pairs(self._espObjects) do
        pcall(function() self:_removeESP(player) end)
    end

    Log("ESP disabled")
end

function Functions.Visual:ToggleESP()
    if self.ESPEnabled then
        self:DisableESP()
    else
        self:EnableESP()
    end
end



------------------------------------------------------------
-- Misc функции
------------------------------------------------------------

Functions.Misc = {}


function Functions.Misc:Init()

    Log("Misc functions ready")

end




------------------------------------------------------------
-- Settings функции
------------------------------------------------------------

Functions.Settings = {}


function Functions.Settings:Init()

    Log("Settings functions ready")

end




------------------------------------------------------------
-- Запуск всех модулей
------------------------------------------------------------

function Functions:LoadAll()


    self:Start()


    self.Player:Init()
    self.Combat:Init()
    self.Visual:Init()
    self.Misc:Init()
    self.Settings:Init()


end




return Functions
