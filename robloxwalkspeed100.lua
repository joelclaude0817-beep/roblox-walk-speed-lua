-- This Roblox script can change your walkspeed to 100.
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Function to set walkspeed
local function setWalkspeed(character)
    if character and character:FindFirstChild("Humanoid") then
        character.Humanoid.WalkSpeed = 100
        print("Walkspeed set to 100!")
    else
        -- Wait for humanoid if it doesn't exist yet
        character:WaitForChild("Humanoid").WalkSpeed = 100
    end
end

-- When character is added
player.CharacterAdded:Connect(setWalkspeed)

-- If character already exists
if player.Character then
    setWalkspeed(player.Character)
end
