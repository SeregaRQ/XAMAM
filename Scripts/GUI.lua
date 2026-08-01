local GUI = {}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer


function GUI:Create()


    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "XAMAM_GUI"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = Player:WaitForChild("PlayerGui")



    local Open = false



    -- Кнопка Open/Close

    local OpenButton = Instance.new("TextButton")
    OpenButton.Parent = ScreenGui
    OpenButton.Name = "OpenClose"
    OpenButton.Size = UDim2.new(0,120,0,45)
    OpenButton.Position = UDim2.new(0.05,0,0.5,0)
    OpenButton.BackgroundColor3 = Color3.fromRGB(25,25,25)
    OpenButton.TextColor3 = Color3.fromRGB(255,255,255)
    OpenButton.Text = "Open/Close"
    OpenButton.TextSize = 16
    OpenButton.BorderSizePixel = 0


    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.Parent = OpenButton
    ButtonCorner.CornerRadius = UDim.new(0,10)




    -- Главное окно

    local Window = Instance.new("Frame")
    Window.Parent = ScreenGui
    Window.Name = "XAMAM_Window"
    Window.Size = UDim2.new(0,520,0,350)
    Window.Position = UDim2.new(0.5,-260,0.5,-175)
    Window.BackgroundColor3 = Color3.fromRGB(20,20,20)
    Window.BorderSizePixel = 0
    Window.Visible = false



    local WindowCorner = Instance.new("UICorner")
    WindowCorner.Parent = Window
    WindowCorner.CornerRadius = UDim.new(0,12)



    -- Название

    local Title = Instance.new("TextLabel")
    Title.Parent = Window
    Title.Size = UDim2.new(1,0,0,40)
    Title.Position = UDim2.new(0,15,0,5)
    Title.BackgroundTransparency = 1
    Title.Text = "XAMAM"
    Title.TextColor3 = Color3.fromRGB(255,255,255)
    Title.TextSize = 22
    Title.TextXAlignment = Enum.TextXAlignment.Left




    -- Линия

    local Line = Instance.new("Frame")
    Line.Parent = Window
    Line.Position = UDim2.new(0,10,0,45)
    Line.Size = UDim2.new(1,-20,0,2)
    Line.BackgroundColor3 = Color3.fromRGB(120,70,255)
    Line.BorderSizePixel = 0




    -- Вкладки

    local Tabs = Instance.new("Frame")
    Tabs.Parent = Window
    Tabs.Position = UDim2.new(0,10,0,60)
    Tabs.Size = UDim2.new(0,140,0,230)
    Tabs.BackgroundTransparency = 1


    local Layout = Instance.new("UIListLayout")
    Layout.Parent = Tabs
    Layout.Padding = UDim.new(0,6)




    -- Область функций

    local Content = Instance.new("Frame")
    Content.Parent = Window
    Content.Position = UDim2.new(0,160,0,60)
    Content.Size = UDim2.new(1,-170,0,230)
    Content.BackgroundColor3 = Color3.fromRGB(30,30,30)
    Content.BorderSizePixel = 0


    local ContentCorner = Instance.new("UICorner")
    ContentCorner.Parent = Content
    ContentCorner.CornerRadius = UDim.new(0,8)




    local TabList = {
        "Player",
        "Combat",
        "Visual",
        "Misc",
        "Settings"
    }



    local Selected



    local function CreateTab(Name)


        local Button = Instance.new("TextButton")

        Button.Parent = Tabs
        Button.Size = UDim2.new(1,0,0,35)
        Button.BackgroundColor3 = Color3.fromRGB(35,35,35)
        Button.TextColor3 = Color3.fromRGB(220,220,220)
        Button.Text = Name
        Button.TextSize = 15
        Button.BorderSizePixel = 0



        local Corner = Instance.new("UICorner")
        Corner.Parent = Button
        Corner.CornerRadius = UDim.new(0,7)



        Button.MouseButton1Click:Connect(function()


            if Selected then
                Selected.BackgroundColor3 = Color3.fromRGB(35,35,35)
            end


            Selected = Button

            Button.BackgroundColor3 = Color3.fromRGB(120,70,255)



            Content:ClearAllChildren()



            local Text = Instance.new("TextLabel")

            Text.Parent = Content
            Text.Size = UDim2.new(1,0,0,40)
            Text.BackgroundTransparency = 1
            Text.Text = Name.." Functions"
            Text.TextColor3 = Color3.fromRGB(255,255,255)
            Text.TextSize = 18


        end)

    end



    for _,Name in ipairs(TabList) do
        CreateTab(Name)
    end




    -- Автор

    local Author = Instance.new("TextLabel")

    Author.Parent = Window
    Author.Position = UDim2.new(0,15,1,-35)
    Author.Size = UDim2.new(0,200,0,25)
    Author.BackgroundTransparency = 1
    Author.Text = "by SeregaRQ"
    Author.TextColor3 = Color3.fromRGB(170,170,170)
    Author.TextSize = 14
    Author.TextXAlignment = Enum.TextXAlignment.Left




    -- Перетаскивание кнопки

    local Dragging = false
    local Start
    local Position



    OpenButton.InputBegan:Connect(function(Input)

        if Input.UserInputType == Enum.UserInputType.Touch
        or Input.UserInputType == Enum.UserInputType.MouseButton1 then


            Dragging = true

            Start = Input.Position
            Position = OpenButton.Position

        end

    end)



    UserInputService.InputChanged:Connect(function(Input)


        if Dragging then


            local Delta = Input.Position - Start


            OpenButton.Position = UDim2.new(
                Position.X.Scale,
                Position.X.Offset + Delta.X,
                Position.Y.Scale,
                Position.Y.Offset + Delta.Y
            )


        end

    end)



    UserInputService.InputEnded:Connect(function(Input)

        Dragging = false

    end)





    -- Открытие окна


    OpenButton.MouseButton1Click:Connect(function()


        Open = not Open

        Window.Visible = Open


        if Open then


            TweenService:Create(
                Window,
                TweenInfo.new(0.25),
                {
                    Size = UDim2.new(0,520,0,350)
                }
            ):Play()


        end


    end)



    return ScreenGui

end



return GUI
