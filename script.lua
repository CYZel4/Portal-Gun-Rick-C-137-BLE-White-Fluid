local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local jugador = Players.LocalPlayer
local mochila = jugador:WaitForChild("Backpack")

local ESCALA_PISTOLA = 0.4
local BLANCO = Color3.fromRGB(255, 255, 255)
local BLANCO_CLARO = Color3.fromRGB(248, 248, 248)
local GRIS_CLARO = Color3.fromRGB(230, 230, 230)
local GRIS = Color3.fromRGB(100, 100, 100)
local GRIS_OSCURO = Color3.fromRGB(50, 50, 50)
local NEGRO = Color3.fromRGB(20, 20, 20)
local COLOR_CUERPO = Color3.fromRGB(150, 150, 145)
local COLOR_CUERPO_OSCURO = Color3.fromRGB(55, 57, 55)
local DURACION_PORTAL = 10
local modoTeletransporte = "Coordenadas"
local portalActual = nil
local conexionAnimacionPortal = nil
local conexionCoordenadas = nil
local conexionAnimacionPistola = nil

local gui = Instance.new("ScreenGui")
gui.Name = "PortalGunGUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = jugador:WaitForChild("PlayerGui")

local ventanaPrincipal = Instance.new("Frame")
ventanaPrincipal.Name = "MenuPortal"
ventanaPrincipal.Size = UDim2.fromOffset(320, 260)
ventanaPrincipal.Position = UDim2.fromScale(0.5, 0.5)
ventanaPrincipal.AnchorPoint = Vector2.new(0.5, 0.5)
ventanaPrincipal.BackgroundColor3 = BLANCO
ventanaPrincipal.Visible = false
ventanaPrincipal.Parent = gui
local esquinaVentana = Instance.new("UICorner")
esquinaVentana.CornerRadius = UDim.new(0, 8)
esquinaVentana.Parent = ventanaPrincipal

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, -40, 0, 35)
titulo.Position = UDim2.fromOffset(12, 10)
titulo.BackgroundTransparency = 1
titulo.Text = "PISTOLA DE PORTALES"
titulo.TextColor3 = NEGRO
titulo.Font = Enum.Font.GothamBold
titulo.TextSize = 18
titulo.TextXAlignment = Enum.TextXAlignment.Center
titulo.Parent = ventanaPrincipal

local subtitulo = Instance.new("TextLabel")
subtitulo.Size = UDim2.new(1, -30, 0, 20)
subtitulo.Position = UDim2.fromOffset(15, 45)
subtitulo.BackgroundTransparency = 1
subtitulo.Text = "Escribe las coordenadas de destino"
subtitulo.TextColor3 = GRIS
subtitulo.Font = Enum.Font.Gotham
subtitulo.TextSize = 12
subtitulo.Parent = ventanaPrincipal

local botonCoordenadas = Instance.new("TextButton")
botonCoordenadas.Name = "ModoCoordenadas"
botonCoordenadas.Size = UDim2.fromOffset(135, 30)
botonCoordenadas.Position = UDim2.fromOffset(15, 65)
botonCoordenadas.BackgroundColor3 = GRIS_OSCURO
botonCoordenadas.Text = "COORDENADAS"
botonCoordenadas.TextColor3 = BLANCO
botonCoordenadas.Font = Enum.Font.GothamBold
botonCoordenadas.TextSize = 11
botonCoordenadas.AutoButtonColor = false
botonCoordenadas.Parent = ventanaPrincipal
local esquinaBoton1 = Instance.new("UICorner")
esquinaBoton1.CornerRadius = UDim.new(0, 6)
esquinaBoton1.Parent = botonCoordenadas

local botonLugar = Instance.new("TextButton")
botonLugar.Name = "ModoPlaceId"
botonLugar.Size = UDim2.fromOffset(135, 30)
botonLugar.Position = UDim2.fromOffset(170, 65)
botonLugar.BackgroundColor3 = GRIS_CLARO
botonLugar.Text = "ID DEL LUGAR"
botonLugar.TextColor3 = GRIS_OSCURO
botonLugar.Font = Enum.Font.GothamBold
botonLugar.TextSize = 11
botonLugar.AutoButtonColor = false
botonLugar.Parent = ventanaPrincipal
local esquinaBoton2 = Instance.new("UICorner")
esquinaBoton2.CornerRadius = UDim.new(0, 6)
esquinaBoton2.Parent = botonLugar

local function crearCampo(nombre, textoEjemplo, posicion, ancho)
	local campo = Instance.new("TextBox")
	campo.Name = nombre
	campo.Size = ancho or UDim2.fromOffset(90, 40)
	campo.Position = posicion
	campo.BackgroundColor3 = GRIS_CLARO
	campo.TextColor3 = NEGRO
	campo.PlaceholderColor3 = GRIS
	campo.PlaceholderText = textoEjemplo
	campo.Text = ""
	campo.Font = Enum.Font.Gotham
	campo.TextSize = 15
	campo.ClearTextOnFocus = false
	campo.Parent = ventanaPrincipal
	local esquina = Instance.new("UICorner")
	esquina.CornerRadius = UDim.new(0, 6)
	esquina.Parent = campo
	return campo
end

local campoX = crearCampo("CoordenadaX", "X", UDim2.fromOffset(15, 105))
local campoY = crearCampo("CoordenadaY", "Y", UDim2.fromOffset(115, 105))
local campoZ = crearCampo("CoordenadaZ", "Z", UDim2.fromOffset(215, 105))
local campoLugar = crearCampo("IdDelLugar", "ID del lugar", UDim2.fromOffset(15, 105), UDim2.fromOffset(290, 40))
campoLugar.Visible = false

local botonCrearPortal = Instance.new("TextButton")
botonCrearPortal.Name = "CrearPortal"
botonCrearPortal.Size = UDim2.new(1, -30, 0, 45)
botonCrearPortal.Position = UDim2.fromOffset(15, 160)
botonCrearPortal.BackgroundColor3 = GRIS_OSCURO
botonCrearPortal.Text = "ABRIR PORTAL"
botonCrearPortal.TextColor3 = BLANCO
botonCrearPortal.Font = Enum.Font.GothamBold
botonCrearPortal.TextSize = 15
botonCrearPortal.AutoButtonColor = false
botonCrearPortal.Parent = ventanaPrincipal
local esquinaBotonPrincipal = Instance.new("UICorner")
esquinaBotonPrincipal.CornerRadius = UDim.new(0, 6)
esquinaBotonPrincipal.Parent = botonCrearPortal

local botonCerrar = Instance.new("TextButton")
botonCerrar.Size = UDim2.fromOffset(28, 28)
botonCerrar.Position = UDim2.new(1, -38, 0, 6)
botonCerrar.BackgroundTransparency = 1
botonCerrar.Text = "×"
botonCerrar.TextColor3 = GRIS
botonCerrar.Font = Enum.Font.GothamBold
botonCerrar.TextSize = 24
botonCerrar.Parent = ventanaPrincipal
botonCerrar.MouseButton1Click:Connect(function()
	ventanaPrincipal.Visible = false
end)

local estado = Instance.new("TextLabel")
estado.Size = UDim2.new(1, -30, 0, 25)
estado.Position = UDim2.fromOffset(15, 215)
estado.BackgroundTransparency = 1
estado.Text = "Escribe las coordenadas X Y Z"
estado.TextColor3 = GRIS
estado.Font = Enum.Font.Gotham
estado.TextSize = 12
estado.Parent = ventanaPrincipal

local function actualizarModo(modo)
	modoTeletransporte = modo
	local usarCoordenadas = modo == "Coordenadas"
	campoX.Visible = usarCoordenadas
	campoY.Visible = usarCoordenadas
	campoZ.Visible = usarCoordenadas
	campoLugar.Visible = not usarCoordenadas
	if usarCoordenadas then
		botonCoordenadas.BackgroundColor3 = GRIS_OSCURO
		botonCoordenadas.TextColor3 = BLANCO
		botonLugar.BackgroundColor3 = GRIS_CLARO
		botonLugar.TextColor3 = GRIS_OSCURO
		subtitulo.Text = "Escribe las coordenadas de destino"
		estado.Text = "Escribe las coordenadas X Y Z"
	else
		botonCoordenadas.BackgroundColor3 = GRIS_CLARO
		botonCoordenadas.TextColor3 = GRIS_OSCURO
		botonLugar.BackgroundColor3 = GRIS_OSCURO
		botonLugar.TextColor3 = BLANCO
		subtitulo.Text = "Escribe el ID del lugar de destino"
		estado.Text = "Escribe el ID del lugar"
	end
	estado.TextColor3 = GRIS
end
botonCoordenadas.MouseButton1Click:Connect(function()
	actualizarModo("Coordenadas")
end)
botonLugar.MouseButton1Click:Connect(function()
	actualizarModo("PlaceId")
end)
actualizarModo("Coordenadas")

local panelCoordenadas = Instance.new("Frame")
panelCoordenadas.Name = "CoordenadasActuales"
panelCoordenadas.Size = UDim2.fromOffset(160, 70)
panelCoordenadas.Position = UDim2.new(1, -175, 1, -85)
panelCoordenadas.BackgroundColor3 = BLANCO
panelCoordenadas.Visible = false
panelCoordenadas.Parent = gui
local esquinaPanel = Instance.new("UICorner")
esquinaPanel.CornerRadius = UDim.new(0, 6)
esquinaPanel.Parent = panelCoordenadas

local tituloCoordenadas = Instance.new("TextLabel")
tituloCoordenadas.Size = UDim2.new(1, -10, 0, 20)
tituloCoordenadas.Position = UDim2.fromOffset(5, 4)
tituloCoordenadas.BackgroundTransparency = 1
tituloCoordenadas.Text = "TU POSICION"
tituloCoordenadas.TextColor3 = NEGRO
tituloCoordenadas.Font = Enum.Font.GothamBold
tituloCoordenadas.TextSize = 11
tituloCoordenadas.Parent = panelCoordenadas

local etiquetaCoordenadas = Instance.new("TextLabel")
etiquetaCoordenadas.Size = UDim2.new(1, -10, 0, 40)
etiquetaCoordenadas.Position = UDim2.fromOffset(5, 24)
etiquetaCoordenadas.BackgroundTransparency = 1
etiquetaCoordenadas.Text = "X: 0.0  Y: 0.0  Z: 0.0"
etiquetaCoordenadas.TextColor3 = GRIS_OSCURO
etiquetaCoordenadas.Font = Enum.Font.Code
etiquetaCoordenadas.TextSize = 12
etiquetaCoordenadas.TextXAlignment = Enum.TextXAlignment.Left
etiquetaCoordenadas.Parent = panelCoordenadas

local function iniciarHUDCoordenadas()
	if conexionCoordenadas then
		conexionCoordenadas:Disconnect()
	end
	panelCoordenadas.Visible = true
	conexionCoordenadas = RunService.RenderStepped:Connect(function()
		local personaje = jugador.Character
		if not personaje then return end
		local raiz = personaje:FindFirstChild("HumanoidRootPart")
		if not raiz then return end
		local pos = raiz.Position
		etiquetaCoordenadas.Text = string.format("X: %.1f  Y: %.1f  Z: %.1f", pos.X, pos.Y, pos.Z)
	end)
end
local function detenerHUDCoordenadas()
	panelCoordenadas.Visible = false
	if conexionCoordenadas then
		conexionCoordenadas:Disconnect()
		conexionCoordenadas = nil
	end
end

local function eliminarPortal()
	if conexionAnimacionPortal then
		conexionAnimacionPortal:Disconnect()
		conexionAnimacionPortal = nil
	end
	if portalActual then
		portalActual:Destroy()
		portalActual = nil
	end
end

local function crearPieza(padre, nombre, tamano, color, material, cframe)
	local pieza = Instance.new("Part")
	pieza.Name = nombre
	pieza.Size = tamano
	pieza.Color = color
	pieza.Material = material
	pieza.CFrame = cframe
	pieza.CanCollide = false
	pieza.CanTouch = false
	pieza.CanQuery = false
	pieza.Massless = true
	pieza.CastShadow = false
	pieza.Parent = padre
	return pieza
end

local function unirPieza(pieza, mango)
	local soldadura = Instance.new("WeldConstraint")
	soldadura.Part0 = mango
	soldadura.Part1 = pieza
	soldadura.Parent = pieza
end

local function crearPistolaPortal()
	local herramienta = Instance.new("Tool")
	herramienta.Name = "Pistola de Portales"
	herramienta.RequiresHandle = true
	herramienta.CanBeDropped = false
	herramienta.ToolTip = "Clic izquierdo para abrir el portal"

	local mango = Instance.new("Part")
	mango.Name = "Handle"
	mango.Size = Vector3.new(0.72, 2.35, 0.72)
	mango.Color = Color3.fromRGB(55, 57, 55)
	mango.Material = Enum.Material.SmoothPlastic
	mango.CanCollide = false
	mango.CanTouch = false
	mango.CanQuery = false
	mango.Massless = true
	mango.CastShadow = false
	mango.Parent = herramienta
	herramienta.Grip = CFrame.new(0, -0.05, -0.15) * CFrame.Angles(math.rad(90), 190, math.rad(-90))

	local cuerpo = crearPieza(herramienta, "CuerpoPrincipal", Vector3.new(3.6, 0.75, 2.1), COLOR_CUERPO, Enum.Material.SmoothPlastic, mango.CFrame * CFrame.new(-1.55, 1.40, 0))
	unirPieza(cuerpo, mango)

	local parteInferior = crearPieza(herramienta, "ParteInferior", Vector3.new(3.25, 0.18, 1.8), Color3.fromRGB(90, 92, 90), Enum.Material.SmoothPlastic, mango.CFrame * CFrame.new(-1.55, 0.97, 0))
	unirPieza(parteInferior, mango)

	local panelFrontal = crearPieza(herramienta, "PanelFrontal", Vector3.new(0.15, 0.62, 1.75), Color3.fromRGB(65, 67, 65), Enum.Material.SmoothPlastic, mango.CFrame * CFrame.new(-3.37, 1.40, 0))
	unirPieza(panelFrontal, mango)

	for i = -1, 1 do
		local emisor = Instance.new("Part")
		emisor.Name = "EmisorBlanco"
		emisor.Shape = Enum.PartType.Cylinder
		emisor.Size = Vector3.new(0.16, 0.43, 0.43)
		emisor.Color = BLANCO
		emisor.Material = Enum.Material.Neon
		emisor.CanCollide = false
		emisor.CanTouch = false
		emisor.CanQuery = false
		emisor.Massless = true
		emisor.CFrame = mango.CFrame * CFrame.new(-3.46, 1.40, i * 0.55) * CFrame.Angles(0, math.rad(90), 0)
		emisor.Parent = herramienta
		unirPieza(emisor, mango)
		local luz = Instance.new("PointLight")
		luz.Color = BLANCO
		luz.Brightness = 1.5
		luz.Range = 4
		luz.Parent = emisor
	end

	local placaSuperior = crearPieza(herramienta, "PlacaSuperior", Vector3.new(2.9, 0.12, 1.75), Color3.fromRGB(170, 170, 165), Enum.Material.SmoothPlastic, mango.CFrame * CFrame.new(-1.40, 1.83, 0))
	unirPieza(placaSuperior, mango)

	local panelRojo = crearPieza(herramienta, "PanelRojo", Vector3.new(0.9, 0.08, 0.62), Color3.fromRGB(210, 45, 45), Enum.Material.Neon, mango.CFrame * CFrame.new(-0.65, 1.93, 0))
	unirPieza(panelRojo, mango)
	local luzRoja = Instance.new("PointLight")
	luzRoja.Color = Color3.fromRGB(255, 40, 40)
	luzRoja.Brightness = 0.5
	luzRoja.Range = 3
	luzRoja.Parent = panelRojo

	local baseCamara = Instance.new("Part")
	baseCamara.Name = "BaseCamara"
	baseCamara.Shape = Enum.PartType.Cylinder
	baseCamara.Size = Vector3.new(0.35, 1.05, 1.05)
	baseCamara.Color = Color3.fromRGB(190, 190, 185)
	baseCamara.Material = Enum.Material.SmoothPlastic
	baseCamara.CanCollide = false
	baseCamara.CanTouch = false
	baseCamara.CanQuery = false
	baseCamara.Massless = true
	baseCamara.CFrame = mango.CFrame * CFrame.new(-2.20, 2.20, 0) * CFrame.Angles(0, 0, math.rad(90))
	baseCamara.Parent = herramienta
	unirPieza(baseCamara, mango)

	local vidrio = Instance.new("Part")
	vidrio.Name = "VidrioEnergia"
	vidrio.Shape = Enum.PartType.Cylinder
	vidrio.Size = Vector3.new(1.75, 1.35, 1.35)
	vidrio.Color = Color3.fromRGB(235, 235, 235)
	vidrio.Material = Enum.Material.Glass
	vidrio.Transparency = 0.48
	vidrio.Reflectance = 0.08
	vidrio.CanCollide = false
	vidrio.CanTouch = false
	vidrio.CanQuery = false
	vidrio.Massless = true
	vidrio.CFrame = mango.CFrame * CFrame.new(-2.20, 2.95, 0) * CFrame.Angles(0, 0, math.rad(90))
	vidrio.Parent = herramienta
	unirPieza(vidrio, mango)

	local parteSuperiorVidrio = Instance.new("Part")
	parteSuperiorVidrio.Name = "ParteSuperiorVidrio"
	parteSuperiorVidrio.Shape = Enum.PartType.Cylinder
	parteSuperiorVidrio.Size = Vector3.new(0.22, 1.35, 1.35)
	parteSuperiorVidrio.Color = Color3.fromRGB(180, 180, 175)
	parteSuperiorVidrio.Material = Enum.Material.SmoothPlastic
	parteSuperiorVidrio.CanCollide = false
	parteSuperiorVidrio.CanTouch = false
	parteSuperiorVidrio.CanQuery = false
	parteSuperiorVidrio.Massless = true
	parteSuperiorVidrio.CFrame = mango.CFrame * CFrame.new(-2.20, 3.82, 0) * CFrame.Angles(0, 0, math.rad(90))
	parteSuperiorVidrio.Parent = herramienta
	unirPieza(parteSuperiorVidrio, mango)

	local nucleo = Instance.new("Part")
	nucleo.Name = "NucleoPortal"
	nucleo.Shape = Enum.PartType.Ball
	nucleo.Size = Vector3.new(0.65, 0.85, 0.65)
	nucleo.Color = BLANCO
	nucleo.Material = Enum.Material.Neon
	nucleo.Transparency = 0.08
	nucleo.CanCollide = false
	nucleo.CanTouch = false
	nucleo.CanQuery = false
	nucleo.Massless = true
	nucleo.CFrame = mango.CFrame * CFrame.new(-2.20, 2.97, 0)
	nucleo.Parent = herramienta
	unirPieza(nucleo, mango)
	local luzNucleo = Instance.new("PointLight")
	luzNucleo.Color = BLANCO
	luzNucleo.Brightness = 3
	luzNucleo.Range = 7
	luzNucleo.Parent = nucleo

	local accesorioNucleo = Instance.new("Attachment")
	accesorioNucleo.Parent = nucleo
	local particulasNucleo = Instance.new("ParticleEmitter")
	particulasNucleo.Color = ColorSequence.new(BLANCO)
	particulasNucleo.LightEmission = 1
	particulasNucleo.LightInfluence = 0
	particulasNucleo.Rate = 18
	particulasNucleo.Lifetime = NumberRange.new(0.3, 0.7)
	particulasNucleo.Speed = NumberRange.new(0.2, 0.8)
	particulasNucleo.SpreadAngle = Vector2.new(180, 180)
	particulasNucleo.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.09),
		NumberSequenceKeypoint.new(1, 0)
	})
	particulasNucleo.Parent = accesorioNucleo

	local mangoInferior = crearPieza(herramienta, "MangoInferior", Vector3.new(0.82, 0.65, 0.82), Color3.fromRGB(48, 50, 48), Enum.Material.SmoothPlastic, mango.CFrame * CFrame.new(0.35, -1.0, 0) * CFrame.Angles(0, 0, math.rad(-18)))
	unirPieza(mangoInferior, mango)

	local mangoSuperior = crearPieza(herramienta, "MangoSuperior", Vector3.new(0.85, 0.75, 0.85), COLOR_CUERPO_OSCURO, Enum.Material.SmoothPlastic, mango.CFrame * CFrame.new(-0.4, 0.8, 0) * CFrame.Angles(0, 0, math.rad(-18)))
	unirPieza(mangoSuperior, mango)

	local insertoMango = crearPieza(herramienta, "InsertoMango", Vector3.new(0.5, 1.7, 0.75), Color3.fromRGB(35, 37, 35), Enum.Material.SmoothPlastic, mango.CFrame * CFrame.new(0.02, 0, -0.38) * CFrame.Angles(0, 0, math.rad(-18)))
	unirPieza(insertoMango, mango)

	local luzMango = crearPieza(herramienta, "LuzMango", Vector3.new(0.08, 1.1, 0.2), BLANCO, Enum.Material.Neon, mango.CFrame * CFrame.new(-0.35, 0.1, -0.43) * CFrame.Angles(0, 0, math.rad(-18)))
	unirPieza(luzMango, mango)

	local accesorioPistola = Instance.new("Attachment")
	accesorioPistola.Position = Vector3.new(-2.2, 3.8, 0)
	accesorioPistola.Parent = mango
	local particulasPistola = Instance.new("ParticleEmitter")
	particulasPistola.Color = ColorSequence.new(BLANCO)
	particulasPistola.LightEmission = 1
	particulasPistola.LightInfluence = 0
	particulasPistola.Rate = 8
	particulasPistola.Lifetime = NumberRange.new(0.25, 0.6)
	particulasPistola.Speed = NumberRange.new(0.1, 0.6)
	particulasPistola.SpreadAngle = Vector2.new(180, 180)
	particulasPistola.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.1),
		NumberSequenceKeypoint.new(1, 0)
	})
	particulasPistola.Parent = accesorioPistola

	if ESCALA_PISTOLA ~= 1 then
		local cframeOriginalMango = mango.CFrame
		local piezas = {}
		for _, objeto in ipairs(herramienta:GetChildren()) do
			if objeto:IsA("BasePart") then
				table.insert(piezas, objeto)
			end
		end
		for _, pieza in ipairs(piezas) do
			local cframeRelativo = cframeOriginalMango:ToObjectSpace(pieza.CFrame)
			local posicionRelativa = cframeRelativo.Position
			local rotacion = cframeRelativo - posicionRelativa
			pieza.Size = pieza.Size * ESCALA_PISTOLA
			pieza.CFrame = cframeOriginalMango * CFrame.new(posicionRelativa * ESCALA_PISTOLA) * rotacion
		end
		for _, objeto in ipairs(herramienta:GetDescendants()) do
			if objeto:IsA("Attachment") then
				if objeto.Parent:IsA("BasePart") then
					objeto.Position = objeto.Position * ESCALA_PISTOLA
				end
			end
		end
	end

	herramienta.Equipped:Connect(function()
		iniciarHUDCoordenadas()
		if conexionAnimacionPistola then
			conexionAnimacionPistola:Disconnect()
		end
		conexionAnimacionPistola = RunService.RenderStepped:Connect(function()
			if not nucleo.Parent then return end
			local pulso = 1 + math.sin(os.clock() * 5) * 0.12
			local tamanoBase = Vector3.new(0.65, 0.85, 0.65) * ESCALA_PISTOLA
			nucleo.Size = tamanoBase * pulso
			luzNucleo.Brightness = 3 + math.sin(os.clock() * 5)
		end)
	end)

	herramienta.Unequipped:Connect(function()
		detenerHUDCoordenadas()
		if conexionAnimacionPistola then
			conexionAnimacionPistola:Disconnect()
			conexionAnimacionPistola = nil
		end
		ventanaPrincipal.Visible = false
	end)

	herramienta.Activated:Connect(function()
		ventanaPrincipal.Visible = not ventanaPrincipal.Visible
		if ventanaPrincipal.Visible then
			if modoTeletransporte == "Coordenadas" then
				estado.Text = "Escribe las coordenadas X Y Z"
			else
				estado.Text = "Escribe el ID del lugar"
			end
			estado.TextColor3 = GRIS
		end
	end)

	herramienta.Parent = mochila
	return herramienta
end

local function crearPortal(posicionObjetivo, idLugarObjetivo)
	eliminarPortal()
	local personaje = jugador.Character
	if not personaje then return end
	local raiz = personaje:FindFirstChild("HumanoidRootPart")
	if not raiz then return end

	local direccionFrontal = raiz.CFrame.LookVector
	local posicionPortal = raiz.Position + direccionFrontal * 7

	local modelo = Instance.new("Model")
	modelo.Name = "PortalBlanco"
	modelo.Parent = workspace
	portalActual = modelo

	local portal = Instance.new("Part")
	portal.Name = "Portal"
	portal.Size = Vector3.new(7, 10, 0.4)
	portal.CFrame = CFrame.lookAt(posicionPortal, posicionPortal + direccionFrontal)
	portal.Color = BLANCO
	portal.Material = Enum.Material.Neon
	portal.Transparency = 0.25
	portal.Anchored = true
	portal.CanCollide = false
	portal.CanTouch = true
	portal.CanQuery = false
	portal.Parent = modelo
	local mallaPortal = Instance.new("SpecialMesh")
	mallaPortal.MeshType = Enum.MeshType.Sphere
	mallaPortal.Scale = Vector3.new(0.55, 1, 0.07)
	mallaPortal.Parent = portal

	local centroPortal = Instance.new("Part")
	centroPortal.Name = "CentroPortal"
	centroPortal.Size = Vector3.new(6.2, 9.2, 0.15)
	centroPortal.CFrame = portal.CFrame * CFrame.new(0, 0, -0.12)
	centroPortal.Color = BLANCO_CLARO
	centroPortal.Material = Enum.Material.Neon
	centroPortal.Transparency = 0.35
	centroPortal.Anchored = true
	centroPortal.CanCollide = false
	centroPortal.CanTouch = false
	centroPortal.CanQuery = false
	centroPortal.Parent = modelo
	local mallaCentro = Instance.new("SpecialMesh")
	mallaCentro.MeshType = Enum.MeshType.Sphere
	mallaCentro.Scale = Vector3.new(0.55, 1, 0.05)
	mallaCentro.Parent = centroPortal

	local luzPortal = Instance.new("PointLight")
	luzPortal.Color = BLANCO
	luzPortal.Brightness = 8
	luzPortal.Range = 18
	luzPortal.Parent = portal

	local accesorio = Instance.new("Attachment")
	accesorio.Parent = portal
	local particulas = Instance.new("ParticleEmitter")
	particulas.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 210, 210))
	})
	particulas.LightEmission = 1
	particulas.LightInfluence = 0
	particulas.Rate = 120
	particulas.Lifetime = NumberRange.new(0.4, 1)
	particulas.Speed = NumberRange.new(1, 4)
	particulas.SpreadAngle = Vector2.new(180, 180)
	particulas.Rotation = NumberRange.new(0, 360)
	particulas.RotSpeed = NumberRange.new(-250, 250)
	particulas.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.2),
		NumberSequenceKeypoint.new(0.5, 0.08),
		NumberSequenceKeypoint.new(1, 0)
	})
	particulas.Parent = accesorio

	for i = 1, 4 do
		local anillo = Instance.new("Part")
		anillo.Name = "AnilloEnergia"
		anillo.Shape = Enum.PartType.Cylinder
		anillo.Size = Vector3.new(0.08, 6 + i * 0.55, 6 + i * 0.55)
		anillo.CFrame = portal.CFrame * CFrame.Angles(math.rad(90), 0, math.rad(i * 45))
		anillo.Color = BLANCO
		anillo.Material = Enum.Material.Neon
		anillo.Transparency = 0.3
		anillo.Anchored = true
		anillo.CanCollide = false
		anillo.CanTouch = false
		anillo.CanQuery = false
		anillo.Parent = modelo
	end

	local tiempoInicio = os.clock()
	conexionAnimacionPortal = RunService.RenderStepped:Connect(function()
		if not modelo.Parent then
			if conexionAnimacionPortal then
				conexionAnimacionPortal:Disconnect()
				conexionAnimacionPortal = nil
			end
			return
		end
		local tiempoTranscurrido = os.clock() - tiempoInicio
		local pulso = 1 + math.sin(tiempoTranscurrido * 5) * 0.06
		portal.Size = Vector3.new(7 * pulso, 10 * pulso, 0.4)
		for i, objeto in ipairs(modelo:GetChildren()) do
			if objeto.Name == "AnilloEnergia" then
				objeto.CFrame = portal.CFrame * CFrame.Angles(math.rad(90), tiempoTranscurrido * (i * 0.8), math.rad(i * 45))
			end
		end
	end)

	local esperaTeletransporte = false
	portal.Touched:Connect(function(toque)
		if esperaTeletransporte then return end
		local personajeActual = jugador.Character
		if not personajeActual then return end
		if not toque:IsDescendantOf(personajeActual) then return end
		local humanoide = personajeActual:FindFirstChildOfClass("Humanoid")
		local raizPersonaje = personajeActual:FindFirstChild("HumanoidRootPart")
		if not humanoide or not raizPersonaje then return end
		esperaTeletransporte = true
		if idLugarObjetivo then
			local exito, errorTeleport = pcall(function()
				TeleportService:Teleport(idLugarObjetivo, jugador)
			end)
			if not exito then
				warn("Error de teletransportacion: " .. tostring(errorTeleport))
				estado.Text = "Error de teletransportacion: " .. tostring(errorTeleport)
				estado.TextColor3 = Color3.fromRGB(180, 60, 60)
				esperaTeletransporte = false
				return
			end
		else
			raizPersonaje.CFrame = CFrame.new(posicionObjetivo + Vector3.new(0, 4, 0))
			raizPersonaje.AssemblyLinearVelocity = Vector3.zero
			raizPersonaje.AssemblyAngularVelocity = Vector3.zero
			task.wait(0.15)
			eliminarPortal()
		end
	end)

	task.delay(DURACION_PORTAL, function()
		if portalActual ~= modelo then return end
		for _, objeto in ipairs(modelo:GetDescendants()) do
			if objeto:IsA("BasePart") then
				TweenService:Create(objeto, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Transparency = 1}):Play()
			elseif objeto:IsA("ParticleEmitter") then
				objeto.Enabled = false
			elseif objeto:IsA("PointLight") then
				TweenService:Create(objeto, TweenInfo.new(0.3), {Brightness = 0}):Play()
			end
		end
		task.wait(0.35)
		eliminarPortal()
	end)
end

botonCrearPortal.MouseButton1Click:Connect(function()
	if modoTeletransporte == "Coordenadas" then
		local x = tonumber(campoX.Text)
		local y = tonumber(campoY.Text)
		local z = tonumber(campoZ.Text)
		if not x or not y or not z then
			estado.Text = "Escribe coordenadas validas"
			estado.TextColor3 = Color3.fromRGB(180, 60, 60)
			return
		end
		local posicionObjetivo = Vector3.new(x, y, z)
		crearPortal(posicionObjetivo, nil)
		estado.Text = string.format("Listo -> X: %.1f Y: %.1f Z: %.1f", x, y, z)
		estado.TextColor3 = GRIS_OSCURO
		ventanaPrincipal.Visible = false
	else
		local idLugar = tonumber(campoLugar.Text)
		if not idLugar or idLugar <= 0 or idLugar % 1 ~= 0 then
			estado.Text = "Escribe un ID valido"
			estado.TextColor3 = Color3.fromRGB(180, 60, 60)
			return
		end
		idLugar = math.floor(idLugar)
		crearPortal(nil, idLugar)
		estado.Text = "Teleportando al lugar: " .. idLugar
		estado.TextColor3 = GRIS_OSCURO
		ventanaPrincipal.Visible = false
	end
end)

local function configurar()
	local pistolaAnterior = mochila:FindFirstChild("Pistola de Portales")
	if pistolaAnterior then
		pistolaAnterior:Destroy()
	end
	local personaje = jugador.Character
	if personaje then
		local equipada = personaje:FindFirstChild("Pistola de Portales")
		if equipada then
			equipada:Destroy()
		end
	end
	crearPistolaPortal()
end

configurar()

jugador.CharacterAdded:Connect(function()
	eliminarPortal()
	detenerHUDCoordenadas()
	ventanaPrincipal.Visible = false
	task.wait(1)
	configurar()
end)
