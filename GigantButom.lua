----------Variables----------
local TweenService = game:GetService("TweenService")

local MetodologiaQueAgenteTaAdotando = {}

local Configs = {
	ScaleUp = 1.1, -- Escalação do Botão
	Time = 0.1, -- Tempo do clique
	Duration = 0.15 -- Duração do aumento
}

----------Function----------
function MetodologiaQueAgenteTaAdotando.FuncaoDoButaum(Butao, ButonConfiguration)

	if not Butao:IsA("TextButton") and not Butao:IsA("ImageButton") then
		return
	end

	-- Clonar configurações
	local Armazenament = table.clone(Configs)

	if ButonConfiguration then
		for i, v in pairs(ButonConfiguration) do
			Armazenament[i] = v
		end
	end

	-- Criar UIScale se não existir
	local UIScale = Butao:FindFirstChildOfClass("UIScale")

	if not UIScale then
		UIScale = Instance.new("UIScale")
		UIScale.Scale = 1
		UIScale.Parent = Butao
	end

	-- TweenInfos
	local HoverInfo = TweenInfo.new(
		Armazenament.Duration,
		Enum.EasingStyle.Quart,
		Enum.EasingDirection.Out
	)

	local ClickInfo = TweenInfo.new(
		Armazenament.Time,
		Enum.EasingStyle.Quad,
		Enum.EasingDirection.Out
	)

	-- Tweens
	local TweenAumentar = TweenService:Create(UIScale, HoverInfo, {
		Scale = Armazenament.ScaleUp
	})

	local TweenNormal = TweenService:Create(UIScale, HoverInfo, {
		Scale = 1
	})

	local TweenClique = TweenService:Create(UIScale, ClickInfo, {
		Scale = 0.95
	})

	-- Eventos
	Butao.MouseEnter:Connect(function()
		TweenAumentar:Play()
	end)
---67---
	Butao.MouseLeave:Connect(function()
		TweenNormal:Play()
	end)

	Butao.MouseButton1Down:Connect(function()
		TweenClique:Play()
	end)

	Butao.MouseButton1Up:Connect(function()
		TweenAumentar:Play()
	end)

	return {
		UIScale = UIScale,
		TweenAumentar = TweenAumentar,
		TweenNormal = TweenNormal
	}
end

return MetodologiaQueAgenteTaAdotando
