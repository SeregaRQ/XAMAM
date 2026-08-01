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
-- Загрузка модуля
------------------------------------------------------------

local function LoadModule(Name, Url)

    local Success, Result = pcall(function()

        local Code = game:HttpGet(Url)

        return loadstring(Code)()

    end)


    if Success then

        Log(Name .. " loaded!")

        return Result

    else

        warn("[ProjectDelta] Failed to load "..Name)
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
        "https://raw.githubusercontent.com/SeregaRQ/XAMAM/refs/heads/main/Scripts/GUI.lua"
    )


    if GUI then

        GUI:Create()

    end



    Log("ProjectDelta loaded successfully!")


end



------------------------------------------------------------
-- Запуск
------------------------------------------------------------

ProjectDelta:Start()


return ProjectDelta
