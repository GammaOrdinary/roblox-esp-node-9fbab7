-- roblox-esp-node-9fbab7 - Roblox ESP
-- Paste the loadstring line from README into your executor, or copy this file to your clipboard.

local Settings = {
    enabled = true,
    showBoxes = true,
    showSkeleton = true,
    showDistance = true,
    showTracers = false,
}

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function onPlayerAdded(player)
    if player == LocalPlayer then
        return
    end
    -- TODO: add your ESP logic here
    print("[roblox-esp-node-9fbab7] player joined: " .. player.Name)
end

Players.PlayerAdded:Connect(onPlayerAdded)

task.spawn(function()
    while task.wait(0.1) do
        if Settings.enabled then
            -- main loop
        end
    end
end)

print("[roblox-esp-node-9fbab7] ESP loaded - " .. os.date("%Y-%m-%d"))
