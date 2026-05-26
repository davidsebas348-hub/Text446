--// AUTO DIVERGENT FIST TOGGLE

_G.AutoDivergent = not _G.AutoDivergent

if not _G.AutoDivergent then
    return
end

getgenv().Delay = 0.2 -- cambia el tiempo aquí

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function setupCharacter(character)

    local humanoid = character:WaitForChild("Humanoid")
    local animator = humanoid:WaitForChild("Animator")

    local AnimationIDs = {
        ["100962226150441"] = true,
        ["95852624447551"] = true,
        ["74145636023952"] = true
    }

    -- evitar conexiones duplicadas
    if _G.DivergentConnection then
        _G.DivergentConnection:Disconnect()
    end

    _G.DivergentConnection =
    animator.AnimationPlayed:Connect(function(track)

        if not _G.AutoDivergent then
            return
        end

        local id = track.Animation.AnimationId:match("%d+")

        if AnimationIDs[id] then

            task.delay(getgenv().Delay,function()

                if not _G.AutoDivergent then
                    return
                end

                local currentChar = player.Character
                if not currentChar then return end

                local move =
                    currentChar:FindFirstChild("Moveset")
                    and currentChar.Moveset:FindFirstChild("Divergent Fist")

                if move then
                    game:GetService("ReplicatedStorage")
                        .Knit.Knit.Services.DivergentFistService.RE.Activated
                        :FireServer(move)
                end
            end)
        end
    end)
end

local character = player.Character or player.CharacterAdded:Wait()
setupCharacter(character)

if not _G.DivergentRespawn then
    _G.DivergentRespawn =
    player.CharacterAdded:Connect(function(char)
        task.wait(1)

        if _G.AutoDivergent then
            setupCharacter(char)
        end
    end)
end
