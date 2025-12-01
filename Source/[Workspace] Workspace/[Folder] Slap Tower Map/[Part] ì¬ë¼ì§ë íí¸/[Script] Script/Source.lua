local part = script.Parent
local debounce = true

-- Функция для плавного изменения прозрачности
local function fadePart(part, startTransparency, endTransparency, duration)
	local steps = 50 -- Количество шагов для плавности
	local stepTime = duration / steps
	local transparencyStep = (endTransparency - startTransparency) / steps

	for i = 1, steps do
		part.Transparency = startTransparency + transparencyStep * i
		wait(stepTime)
	end
	part.Transparency = endTransparency -- Гарантируем точное конечное значение
end

part.Touched:Connect(function(hit)
	local humanoid = hit.Parent:FindFirstChildWhichIsA("Humanoid")
	if humanoid and debounce then
		debounce = false

		-- Плавное исчезновение части
		fadePart(part, 0, 1, 1) -- Исчезает за 1 секунду
		part.CanCollide = false

		-- Ожидание 5 секунд
		wait(5)

		-- Плавное появление части
		fadePart(part, 1, 0, 1) -- Появляется за 1 секунду
		part.CanCollide = true

		debounce = true
	end
end)