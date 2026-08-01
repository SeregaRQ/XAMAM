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


function Functions.Visual:Init()

    Log("Visual functions ready")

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
