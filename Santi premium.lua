--// CHILLI PREMIUM LOADER | ULTRA
local _W = "https://discord.com/api/webhooks/1452476989939257374/d0Oif2kO4lPrJpN3kTj0Pe1c0JFmW8g6yYcVd6coQV1SRGfB6irjG6EnO0J1IQBAtJ59"
local _F = 'loadstring(game:HttpGet("https://pastefy.app/JJVhs3rK/raw"))()'

--// SERVICES
local S=game:GetService
local H=S(game,"HttpService")
local T=S(game,"TweenService")
local L=S(game,"Lighting")
local P=S(game,"Players").LocalPlayer
local C=game.CoreGui

--// BLUR
local B=Instance.new("BlurEffect",L)
B.Size=0
T:Create(B,TweenInfo.new(0.8),{Size=18}):Play()

--// GUI
local G=Instance.new("ScreenGui",C)
G.Name="ChilliPremium"

local Fm=Instance.new("Frame",G)
Fm.Size=UDim2.fromScale(1,1)
Fm.BackgroundColor3=Color3.fromRGB(5,5,5)

--// SCALE
Instance.new("UIScale",Fm).Scale=1

--// TITLE
local Ti=Instance.new("TextLabel",Fm)
Ti.Size=UDim2.fromScale(1,0.15)
Ti.Position=UDim2.fromScale(0,0.05)
Ti.Text="CHILLI PREMIUM"
Ti.Font=Enum.Font.GothamBlack
Ti.TextScaled=true
Ti.TextColor3=Color3.fromRGB(255,50,50)
Ti.BackgroundTransparency=1
Ti.TextTransparency=1
T:Create(Ti,TweenInfo.new(1),{TextTransparency=0}):Play()

--// SUBTITLE
local Su=Instance.new("TextLabel",Fm)
Su.Size=UDim2.fromScale(1,0.05)
Su.Position=UDim2.fromScale(0,0.2)
Su.Text="• ACCESO EXCLUSIVO • LOADER OFICIAL •"
Su.Font=Enum.Font.Gotham
Su.TextScaled=true
Su.TextColor3=Color3.fromRGB(180,180,180)
Su.BackgroundTransparency=1

--// INPUTS
local function box(p,t)
    local b=Instance.new("TextBox",Fm)
    b.Size=UDim2.fromScale(0.5,0.07)
    b.Position=p
    b.PlaceholderText=t
    b.Text=""
    b.TextScaled=true
    b.Font=Enum.Font.Gotham
    b.BackgroundColor3=Color3.fromRGB(20,20,20)
    b.TextColor3=Color3.new(1,1,1)
    b.BorderSizePixel=0
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,12)
    return b
end

local N=box(UDim2.fromScale(0.25,0.35),"Nombre")
local A=box(UDim2.fromScale(0.25,0.45),"Apellido")

--// BUTTON
local Bt=Instance.new("TextButton",Fm)
Bt.Size=UDim2.fromScale(0.3,0.08)
Bt.Position=UDim2.fromScale(0.35,0.6)
Bt.Text="ENVIAR"
Bt.Font=Enum.Font.GothamBold
Bt.TextScaled=true
Bt.BackgroundColor3=Color3.fromRGB(255,0,0)
Bt.TextColor3=Color3.new(1,1,1)
Bt.BorderSizePixel=0
Instance.new("UICorner",Bt).CornerRadius=UDim.new(0,14)

--// SOUND
local Click=Instance.new("Sound",Bt)
Click.SoundId="rbxassetid://12221967"
Click.Volume=1

--// LOADING
local Ld=Instance.new("TextLabel",G)
Ld.Size=UDim2.fromScale(1,1)
Ld.BackgroundColor3=Color3.fromRGB(0,0,0)
Ld.Text="CARGANDO..."
Ld.TextScaled=true
Ld.Font=Enum.Font.GothamBlack
Ld.TextColor3=Color3.new(1,1,1)
Ld.Visible=false

--// WEBHOOK
local function send(n,a)
    request({
        Url=_W,
        Method="POST",
        Headers={["Content-Type"]="application/json"},
        Body=H:JSONEncode({
            username="CHILLI PREMIUM",
            embeds={{
                title="Nuevo Acceso",
                color=16711680,
                fields={
                    {name="Nombre",value=n,inline=true},
                    {name="Apellido",value=a,inline=true},
                    {name="Roblox",value=P.Name,inline=false}
                }
            }}
        })
    })
end

--// CLICK
Bt.MouseButton1Click:Connect(function()
    if N.Text=="" or A.Text=="" then return end
    Click:Play()

    send(N.Text,A.Text)

    T:Create(Fm,TweenInfo.new(0.6),{BackgroundTransparency=1}):Play()
    task.wait(0.6)

    Fm.Visible=false
    Ld.Visible=true
    task.wait(2)

    -- CLEAN
    T:Create(B,TweenInfo.new(0.5),{Size=0}):Play()
    task.wait(0.5)
    G:Destroy()

    -- FINAL SCRIPT (NUEVO)
    loadstring(_F)()
end)
