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
-- Загрузка файлов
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

        warn("[ProjectDelta] Error loading "..Name)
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
        "ТВОЯ_RAW_ССЫЛКА_GUI.lua"
    )


    if GUI then

        GUI:Create()

    end



    Log("ProjectDelta loaded successfully!")

end



------------------------------------------------------------
-- Старт
------------------------------------------------------------

ProjectDelta:Start()


return ProjectDelta
