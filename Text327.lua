local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function teleportToNikilis()
	local character = player.Character or player.CharacterAdded:Wait()
	local root = character:WaitForChild("HumanoidRootPart")
	
	-- Buscar modelo Nikilis en todo el Workspace
	local target = workspace:FindFirstChild("Nikilis", true)
	if not target then
		warn("No se encontró el Lobby")
		return
	end
	
	-- Buscar cabeza
	local head = target:FindFirstChild("Head", true)
	if not head or not head:IsA("BasePart") then
		warn("No hay lobby")
		return
	end
	
	-- Teleport arriba de la cabeza
	root.CFrame = head.CFrame + Vector3.new(0, 5, 0)
end

teleportToNikilis()
