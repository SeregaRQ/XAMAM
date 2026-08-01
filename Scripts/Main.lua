--========================================================--
-- ProjectDelta
-- Главный загрузчик проекта
-- Автор: SeregaRQ SIGMA
-- Версия: 1.0.0
--========================================================--


local ProjectDelta = {}


ProjectDelta.Version = "1.0.0"


ProjectDelta.Loaded = false



------------------------------------------------------------
-- Лог
------------------------------------------------------------

local function Log(Text)

    print("[ProjectDelta] " .. Text)

end



------------------------------------------------------------
-- Загрузка модулей
------------------------------------------------------------

local function LoadModule(Name, Url)

    local Success, Result = pcall(function()

        local Code = game:HttpGet(Url)

        local Module = loadstring(Code)()

        return Module

    end)


    if Success then

        Log(Name .. " loaded!")

        return Result

    else

        warn("[ProjectDelta] Error loading " .. Name)
        warn(Result)

    end

end



------------------------------------------------------------
-- Запуск проекта
------------------------------------------------------------

function ProjectDelta:Start()


    if self.Loaded then
        return
    end


    self.Loaded = true


    Log("Starting ProjectDelta...")



    --------------------------------------------------------
    -- GUI
    --------------------------------------------------------

    local GUI = LoadModule(
        "GUI",
        "https://raw.githubusercontent.com/SeregaRQ/XAMAM/main/Scripts/GUI.lua"
    )


    if GUI then

        GUI:Create()

    end



    --------------------------------------------------------
    -- Functions
    --------------------------------------------------------

    local Functions = LoadModule(
        "Functions",
        "https://raw.githubusercontent.com/SeregaRQ/XAMAM/main/Scripts/Functions.lua"
    )


    if Functions then

        Functions:LoadAll()

    end



    Log("ProjectDelta loaded successfully!")


end



------------------------------------------------------------
-- Запуск
------------------------------------------------------------

ProjectDelta:Start()



return ProjectDelta
