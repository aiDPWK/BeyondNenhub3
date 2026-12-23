
-- BEYOND NEN HUB
-- AERIAL COMBAT V2
-- Para seu próprio jogo no Roblox Studio

local RunService = game:GetService("RunService")

local HEIGHT_HIGH = 22
local HEIGHT_ATTACK = 7

local HIGH_DURATION = 1.2
local ATTACK_DURATION = 1.5

local SPEED = 35

local function startAerialCombat(player, target)
    local character = player.Character
    if not character then return end

    local root = character:FindFirstChild("HumanoidRootPart")
    local humanoid = character:FindFirstChildOfClass("Humanoid")

    if not root or not humanoid then return end

    local attacking = false
    local elapsed = 0

    local connection

    connection = RunService.Heartbeat:Connect(function(dt)

        if humanoid.Health <= 0 or not target.Parent then
            connection:Disconnect()
            root.AssemblyLinearVelocity = Vector3.zero
            return
        end

        local targetRoot =
            target:FindFirstChild("HumanoidRootPart")

        local targetHumanoid =
            target:FindFirstChildOfClass("Humanoid")

        if not targetRoot or not targetHumanoid
            or targetHumanoid.Health <= 0 then
            connection:Disconnect()
            root.AssemblyLinearVelocity = Vector3.zero
            return
        end

        elapsed += dt

        local duration = attacking
            and ATTACK_DURATION
            or HIGH_DURATION

        if elapsed >= duration then
            elapsed = 0
            attacking = not attacking
        end

        local height = attacking
            and HEIGHT_ATTACK
            or HEIGHT_HIGH

        local destination =
            targetRoot.Position + Vector3.new(0, height, 0)

        local direction = destination - root.Position

        if direction.Magnitude > 0.5 then
            root.AssemblyLinearVelocity =
                direction.Unit * math.min(
                    SPEED,
                    direction.Magnitude * 3
                )
        else
            root.AssemblyLinearVelocity = Vector3.
