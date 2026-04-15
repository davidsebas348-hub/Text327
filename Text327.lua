local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function findMapModel()
	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("Model") then
			local coin = obj:FindFirstChild("CoinContainer")
			local spawns = obj:FindFirstChild("Spawns")

			if coin and spawns then
				return obj
			end
		end
	end
end

local function teleportToMap()
	local character = player.Character or player.CharacterAdded:Wait()
	local root = character:WaitForChild("HumanoidRootPart")

	local mapModel
	repeat
		task.wait(0.2)
		mapModel = findMapModel()
	until mapModel

	local spawns = mapModel:FindFirstChild("Spawns")
	if not spawns then return end

	local spawnList = {}

	for _, v in pairs(spawns:GetDescendants()) do
		if v:IsA("BasePart") and v.Name == "Spawn" then
			table.insert(spawnList, v)
		end
	end

	if #spawnList == 0 then return end

	local randomSpawn = spawnList[math.random(1, #spawnList)]
	root.CFrame = randomSpawn.CFrame + Vector3.new(0, 3, 0)
end

local function teleportToLobby()
	local character = player.Character or player.CharacterAdded:Wait()
	local root = character:WaitForChild("HumanoidRootPart")

	local nikilis = workspace:FindFirstChild("Nikilis", true)

	if nikilis then
		local head = nikilis:FindFirstChild("Head", true)

		if head and head:IsA("BasePart") then
			root.CFrame = head.CFrame + Vector3.new(0, 5, 0)
			return
		end
	end

	-- Si no encuentra Nikilis
	root.CFrame = CFrame.new(14, 516, -25)
end

if getgenv().TeleportMode == "mapa" then
	teleportToMap()
elseif getgenv().TeleportMode == "lobby" then
	teleportToLobby()
end
