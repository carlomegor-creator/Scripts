local tool = script.Parent
local laser = Instance.new("Part")
laser.Size = Vector3.new(0.2, 0.2, 100) -- Ajusta el tamaño y la forma del láser
laser.Anchored = true
laser.CanCollide = false
laser.Transparency = 0.5
laser.Parent = workspace

local function fireLaser()
    local player = game.Players.LocalPlayer
    local mouse = player:GetMouse()
    local ray = Ray.new(mouse.Hit.p, (mouse.Hit.p - mouse.Hit.Normal).unit * 1000)
    local hit, position = workspace:FindPartOnRay(ray, player.Character)
    if hit then
        laser.Position = position
        laser.Size = Vector3.new(0.2, 0.2, (position - mouse.Hit.p).magnitude)
    end
end

tool.Equipped:Connect(function()
    while tool.Parent do
        fireLaser()
        wait(0.01) -- Ajusta el intervalo para controlar la frecuencia de disparo
    end
end)
