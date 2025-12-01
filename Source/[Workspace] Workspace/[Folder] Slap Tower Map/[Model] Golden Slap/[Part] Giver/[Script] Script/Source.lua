local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

-- Укажите путь к модели с предметом в игре
local model = game.Workspace:FindFirstChild("Golden Slap") -- Убедитесь, что имя модели совпадает
local part = script.Parent -- Часть, к которой привязан скрипт (например, Part, который игрок должен коснуться)

-- Получаем DataStore для сохранения информации о выданных предметах
local itemDataStore = DataStoreService:GetDataStore("PlayerItems")

-- Проверка, существует ли модель
if not model then
	warn("Модель 'Golden Slap' не найдена в Workspace!")
	return
end

-- Проверка, является ли модель MeshPart
if not model:IsA("MeshPart") then
	warn("Модель 'Golden Slap' не является MeshPart!")
	return
end

-- Функция для создания Tool из MeshPart
local function createToolFromMeshPart(meshPart)
	local tool = Instance.new("Tool")
	tool.Name = "Golden Slap" -- Имя инструмента совпадает с моделью
	tool.RequiresHandle = true

	-- Клонируем MeshPart и устанавливаем его как Handle для Tool
	local clonedMeshPart = meshPart:Clone()
	clonedMeshPart.Name = "Handle"
	clonedMeshPart.Parent = tool

	-- Настраиваем свойства Tool
	tool.GripPos = Vector3.new(0, 0, 0) -- Настройте позицию хвата, если нужно
	tool.CanBeDropped = true -- Можно ли выбросить инструмент
	tool.ManualActivationOnly = false -- Автоматическая активация при экипировке

	return tool
end

-- Функция, вызываемая при касании объекта
local function onTouch(hit)
	local character = hit.Parent -- Получаем персонажа, который коснулся
	local player = Players:GetPlayerFromCharacter(character) -- Получаем игрока из персонажа

	if player then
		-- Проверяем, получал ли игрок предмет ранее
		local playerId = "Player_" .. player.UserId
		local hasReceivedItem = itemDataStore:GetAsync(playerId)

		if not hasReceivedItem then
			-- Создаем Tool из MeshPart модели Golden Slap
			local newTool = createToolFromMeshPart(model)
			-- Помещаем Tool в StarterPack
			newTool.Parent = game.StarterPack
			-- Сохраняем информацию, что игрок получил предмет
			itemDataStore:SetAsync(playerId, true)
			print("Игрок " .. player.Name .. " получил Golden Slap в StarterPack!")
		else
			print("Игрок " .. player.Name .. " уже получил Golden Slap!")
		end
	end
end

-- Очистка DataStore при выходе игрока (чтобы он мог взять предмет при перезаходе)
Players.PlayerRemoving:Connect(function(player)
	local playerId = "Player_" .. player.UserId
	itemDataStore:RemoveAsync(playerId)
	print("Данные игрока " .. player.Name .. " очищены из DataStore.")
end)

-- Привязываем функцию к событию касания
part.Touched:Connect(onTouch)