local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function setupCharacter(char)
    local root = char:WaitForChild("HumanoidRootPart")

    root.Touched:Connect(function(hit)
        local otherChar = hit.Parent
        if otherChar and otherChar ~= char then
            local humanoid = otherChar:FindFirstChildOfClass("Humanoid")
            local otherRoot = otherChar:FindFirstChild("HumanoidRootPart")

            if humanoid and otherRoot then
                -- Направление от тебя к игроку
                local direction = (otherRoot.Position - root.Position).Unit

                -- Сила флинга
                otherRoot.AssemblyLinearVelocity =
                    direction * 300 + Vector3.new(0, 150, 0)
            end
        end
    end)
end

if LocalPlayer.Character then
    setupCharacter(LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(setupCharacter)
