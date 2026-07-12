local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local platforms = {
    Vector3.new(-2651.383789, -218.425552, -289.076080),
    Vector3.new(-2622.382324, -218.388870, -290.306274),
    Vector3.new(-2635.981445, -218.425552, -289.571869)
}

local function pressStartButtonWithDelay()
    task.wait(2.4)
    local startBtn = workspace:FindFirstChild("Start", true)
    if startBtn then
        local prompt = startBtn:FindFirstChildWhichIsA("ProximityPrompt", true)
        if prompt then
            fireproximityprompt(prompt)
        end
    end
end

local function flyTo(pos)
    local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if root then
        local tween = TweenService:Create(root, TweenInfo.new(2, Enum.EasingStyle.Linear), {CFrame = CFrame.new(pos)})
        tween:Play()
        tween.Completed:Wait()
    end
end

task.wait(4)
local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
if root then
    root.CFrame = CFrame.new(platforms[1])
    task.wait(2)
    flyTo(platforms[2])
    pressStartButtonWithDelay()
end

while true do
    local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if root then
        local someoneNear = false
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                if (player.Character.HumanoidRootPart.Position - root.Position).Magnitude < 15 then
                    someoneNear = true
                    break
                end
            end
        end

        if someoneNear then
            for _, pos in pairs(platforms) do
                local isFree = true
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        if (player.Character.HumanoidRootPart.Position - pos).Magnitude < 15 then
                            isFree = false
                            break
                        end
                    end
                end
                
                if isFree then
                    flyTo(pos)
                    pressStartButtonWithDelay()
                    break
                end
            end
        end
    end
    task.wait(0.5)
end
