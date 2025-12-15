local _A=game:GetService("Players")
local _B=game:GetService("ReplicatedStorage")
local _C=game:GetService("UserInputService")
local _D=game:GetService("RunService")
local _E=game:GetService("TweenService")
local _F=_A.LocalPlayer
local _G=_B:WaitForChild("RemoteEvents"):WaitForChild("ModuleScript"):WaitForChild("Death")

local _H=nil
local _I=false
local _J=false

local function _K(frame)
    local a,b,c
    frame.InputBegan:Connect(function(d)
        if d.UserInputType==Enum.UserInputType.MouseButton1 or d.UserInputType==Enum.UserInputType.Touch then
            a=true
            b=d.Position
            c=frame.Position
        end
    end)
    frame.InputEnded:Connect(function(d)
        a=false
    end)
    _C.InputChanged:Connect(function(d)
        if a and (d.UserInputType==Enum.UserInputType.MouseMovement or d.UserInputType==Enum.UserInputType.Touch) then
            local e=d.Position-b
            frame.Position=UDim2.new(c.X.Scale,c.X.Offset+e.X,c.Y.Scale,c.Y.Offset+e.Y)
        end
    end)
end

local _L=Instance.new("ScreenGui",_F.PlayerGui)
_L.Name="DeathHub"
_L.ResetOnSpawn=false

local _M=Instance.new("Frame",_L)
_M.Size=UDim2.new(0,420,0,260)
_M.Position=UDim2.new(0.5,-210,0.5,-130)
_M.BackgroundColor3=Color3.new(0,0,0)
_M.BorderColor3=Color3.new(1,1,1)
_K(_M)

local _N=Instance.new("TextLabel",_M)
_N.Size=UDim2.new(1,0,0,30)
_N.Text="DEATH CONTROL"
_N.TextColor3=Color3.new(1,1,1)
_N.BackgroundTransparency=1

local _O=Instance.new("Frame",_M)
_O.Size=UDim2.new(1,0,0,2)
_O.Position=UDim2.new(0,0,0,30)
_O.BackgroundColor3=Color3.new(1,1,1)

local _P=Instance.new("TextButton",_M)
_P.Size=UDim2.new(0,30,0,30)
_P.Position=UDim2.new(1,-30,0,0)
_P.Text="_"
_P.TextColor3=Color3.new(1,1,1)
_P.BackgroundColor3=Color3.new(0,0,0)
_P.BorderColor3=Color3.new(1,1,1)

local _Q=false
_P.MouseButton1Click:Connect(function()
    _Q=not _Q
    if _Q then
        for _,c in pairs(_M:GetChildren()) do
            if c~=_N and c~=_O and c~=_P then
                c.Visible=false
            end
        end
        local t=TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
        local g={Size=UDim2.new(0,200,0,30)}
        _E:Create(_M,t,g):Play()
    else
        for _,c in pairs(_M:GetChildren()) do c.Visible=true end
        local t=TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
        local g={Size=UDim2.new(0,420,0,260)}
        _E:Create(_M,t,g):Play()
    end
end)

local _R=Instance.new("Frame",_M)
_R.Size=UDim2.new(0,2,1,-30)
_R.Position=UDim2.new(0.5,-1,0,30)
_R.BackgroundColor3=Color3.new(1,1,1)

local _S=Instance.new("Frame",_M)
_S.Size=UDim2.new(0.5,-1,1,-31)
_S.Position=UDim2.new(0,0,0,31)
_S.BackgroundTransparency=1

local _T=Instance.new("TextLabel",_S)
_T.Size=UDim2.new(1,0,0,25)
_T.Text="PLAYERS"
_T.TextColor3=Color3.new(1,1,1)
_T.BackgroundTransparency=1

local _U=Instance.new("Frame",_S)
_U.Size=UDim2.new(1,0,0,1)
_U.Position=UDim2.new(0,0,0,25)
_U.BackgroundColor3=Color3.new(1,1,1)

local _V=Instance.new("ScrollingFrame",_S)
_V.Size=UDim2.new(1,0,1,-26)
_V.Position=UDim2.new(0,0,0,26)
_V.CanvasSize=UDim2.new(0,0,0,0)
_V.ScrollBarThickness=4
_V.BackgroundTransparency=1

local _W=Instance.new("UIListLayout",_V)

local _X=Instance.new("Frame",_M)
_X.Size=UDim2.new(0.5,-1,1,-31)
_X.Position=UDim2.new(0.5,1,0,31)
_X.BackgroundTransparency=1

local _Y=Instance.new("TextLabel",_X)
_Y.Size=UDim2.new(1,0,0,25)
_Y.Text="ACTIONS"
_Y.TextColor3=Color3.new(1,1,1)
_Y.BackgroundTransparency=1

local _Z=Instance.new("Frame",_X)
_Z.Size=UDim2.new(1,0,0,1)
_Z.Position=UDim2.new(0,0,0,25)
_Z.BackgroundColor3=Color3.new(1,1,1)

local _aa=Instance.new("UIListLayout",_X)
_aa.Padding=UDim.new(0,6)
_aa.SortOrder=Enum.SortOrder.LayoutOrder
_aa.FillDirection=Enum.FillDirection.Vertical

local function _ab()
    for _,c in pairs(_V:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    for _,p in pairs(_A:GetPlayers()) do
        local b=Instance.new("TextButton",_V)
        b.Size=UDim2.new(1,0,0,30)
        b.Text=p.Name
        b.BackgroundColor3=Color3.new(0,0,0)
        b.BorderColor3=Color3.new(1,1,1)
        b.TextColor3=Color3.new(1,1,1)
        b.MouseButton1Click:Connect(function()
            _H=p.Name
            _G:FireServer(p.Name)
            if _I then
                _J.Text=_H and ("Loop Target: ".._H) or "Loop Target: NONE"
            end
        end)
    end
    _V.CanvasSize=UDim2.new(0,0,0,_W.AbsoluteContentSize.Y)
end

_A.PlayerAdded:Connect(_ab)
_A.PlayerRemoving:Connect(_ab)
_ab()

local function _ac(t)
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(1,-20,0,35)
    b.Text=t
    b.BackgroundColor3=Color3.new(0,0,0)
    b.BorderColor3=Color3.new(1,1,1)
    b.TextColor3=Color3.new(1,1,1)
    b.Parent=_X
    return b
end

local _ad=_ac("Kill All")
local _ae=_ac("Random")
local _af=_ac("Loop Kill All")
local _ag=_ac("Loop Target")

_ad.MouseButton1Click:Connect(function()
    for _,p in ipairs(_A:GetPlayers()) do
        if p~=_F then _G:FireServer(p.Name) end
    end
end)

_ae.MouseButton1Click:Connect(function()
    local t={}
    for _,p in ipairs(_A:GetPlayers()) do
        if p~=_F then table.insert(t,p) end
    end
    if #t>0 then
        local p=t[math.random(#t)]
        _H=p.Name
        _G:FireServer(_H)
    end
end)

_ag.MouseButton1Click:Connect(function()
    _I=not _I
    if _I then
        _ag.Text=_H and ("Loop Target: ".._H) or "Loop Target: NONE"
    else
        _ag.Text="Loop Target"
    end
end)

_af.MouseButton1Click:Connect(function()
    _J=not _J
    _af.Text=_J and "Loop Kill All" or "Loop Kill All"
end)

_D.Heartbeat:Connect(function()
    if _I and _H then _G:FireServer(_H) end
    if _J then
        for _,p in ipairs(_A:GetPlayers()) do
            if p~=_F then _G:FireServer(p.Name) end
        end
    end
end)

_F.CharacterAdded:Connect(_ab)
