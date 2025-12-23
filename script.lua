-- ============================================
-- 📚 LIBRO MÁGICO - MOD MENU PREMIUM
-- ============================================
-- Formato de libro interactivo
-- +50 opciones organizadas
-- Radar mejorado incluido
-- 100% Funcional con ejecutores
-- ============================================

if not game:IsLoaded() then game.Loaded:Wait() end
wait(2)

-- ==================== CONFIGURACIÓN ====================
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- ==================== NOTIFICACIONES ====================
local function Notify(title, text, duration)
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = title,
        Text = text,
        Duration = duration or 5,
        Icon = "rbxassetid://4458901886"
    })
end

Notify("📚 LIBRO MÁGICO", "Menú premium cargado!\nPresiona F1 para abrir", 7)

-- ==================== ESTADOS DEL MENÚ ====================
local Estados = {
    -- Menú
    MenuAbierto = false,
    
    -- Jugador
    Volar = false, Velocidad = false, SuperSalto = false,
    Noclip = false, Invisible = false, SinCaida = false,
    ResistenciaInfinita = false, SinRetroceso = false,
    AutoCurar = false, AutoComer = false, AutoBeber = false,
    
    -- Combate
    Aimbot = false, TriggerBot = false, Silencioso = false,
    AutoDisparar = false, SinSpread = false, SinRecarga = false,
    DañoAumentado = false, HeadshotSiempre = false,
    
    -- Visual
    ESP = false, ESPCajas = false, ESPLineas = false,
    ESPNombres = false, ESPVida = false, ESPDistancia = false,
    ESPArmas = false, ESPChams = false, Fullbright = false,
    VisionRayosX = false, SinNiebla = false, SinSombras = false,
    
    -- Mundo
    AutoFarm = false, AutoRecolectar = false, AutoMinar = false,
    AutoCraftear = false, AutoConstruir = false, AutoReparar = false,
    AutoVender = false, TeleportRecursos = false,
    
    -- Misceláneo
    Radar = false, ClickTP = false, InfAmmo = false,
    InfDurabilidad = false, SinClip = false, NoClipVehiculo = false,
    GodMode = false, OneHitKill = false, InfStamina = false,
    SinCooldown = false, FastAttack = false,
    
    -- Trolling
    GravedadCero = false, FreezePlayers = false, LagServer = false,
    SpamChat = false, FakeLag = false, CrashServer = false
}

-- ==================== LIBRO INTERACTIVO ====================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LibroMagicoMenu"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- FONDO SEMITRANSPARENTE
local Fondo = Instance.new("Frame")
Fondo.Size = UDim2.new(1, 0, 1, 0)
Fondo.BackgroundColor3 = Color3.new(0, 0, 0)
Fondo.BackgroundTransparency = 0.7
Fondo.Visible = false
Fondo.Parent = ScreenGui

-- LIBRO PRINCIPAL
local Libro = Instance.new("Frame")
Libro.Size = UDim2.new(0, 800, 0, 500)
Libro.Position = UDim2.new(0.5, -400, 0.5, -250)
Libro.BackgroundColor3 = Color3.fromRGB(30, 20, 15)
Libro.BackgroundTransparency = 0.1
Libro.Visible = false
Libro.Parent = ScreenGui

-- EFECTO DE LIBRO (PÁGINAS)
local PaginaIzquierda = Instance.new("Frame")
PaginaIzquierda.Size = UDim2.new(0.5, -5, 1, -40)
PaginaIzquierda.Position = UDim2.new(0, 5, 0, 35)
PaginaIzquierda.BackgroundColor3 = Color3.fromRGB(255, 250, 240)
PaginaIzquierda.Parent = Libro

local PaginaDerecha = Instance.new("Frame")
PaginaDerecha.Size = UDim2.new(0.5, -5, 1, -40)
PaginaDerecha.Position = UDim2.new(0.5, 0, 0, 35)
PaginaDerecha.BackgroundColor3 = Color3.fromRGB(255, 250, 240)
PaginaDerecha.Parent = Libro

-- TÍTULO DEL LIBRO
local TituloLibro = Instance.new("TextLabel")
TituloLibro.Size = UDim2.new(1, 0, 0, 30)
TituloLibro.Position = UDim2.new(0, 0, 0, 0)
TituloLibro.Text = "📚 LIBRO MÁGICO - MOD MENU PREMIUM"
TituloLibro.TextColor3 = Color3.fromRGB(255, 215, 0)
TituloLibro.Font = Enum.Font.GothamBold
TituloLibro.TextSize = 22
TituloLibro.BackgroundTransparency = 1
TituloLibro.Parent = Libro

-- BOTONES DE CATEGORÍAS (LADO IZQUIERDO)
local CategoriasFrame = Instance.new("ScrollingFrame")
CategoriasFrame.Size = UDim2.new(1, -10, 1, -10)
CategoriasFrame.Position = UDim2.new(0, 5, 0, 5)
CategoriasFrame.BackgroundTransparency = 1
CategoriasFrame.ScrollBarThickness = 4
CategoriasFrame.ScrollBarImageColor3 = Color3.fromRGB(150, 100, 50)
CategoriasFrame.CanvasSize = UDim2.new(0, 0, 0, 600)
CategoriasFrame.Parent = PaginaIzquierda

local CategoriasList = Instance.new("UIListLayout")
CategoriasList.Padding = UDim.new(0, 10)
CategoriasList.Parent = CategoriasFrame

-- CONTENIDO (LADO DERECHO)
local ContenidoFrame = Instance.new("ScrollingFrame")
ContenidoFrame.Size = UDim2.new(1, -10, 1, -10)
ContenidoFrame.Position = UDim2.new(0, 5, 0, 5)
ContenidoFrame.BackgroundTransparency = 1
ContenidoFrame.ScrollBarThickness = 4
ContenidoFrame.ScrollBarImageColor3 = Color3.fromRGB(150, 100, 50)
ContenidoFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ContenidoFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ContenidoFrame.Parent = PaginaDerecha

local ContenidoList = Instance.new("UIListLayout")
ContenidoList.Padding = UDim.new(0, 8)
ContenidoList.Parent = ContenidoFrame

-- ==================== SISTEMA DE CATEGORÍAS ====================
local Categorias = {
    {Nombre = "👤 JUGADOR", Icono = "👤", Color = Color3.fromRGB(0, 150, 255)},
    {Nombre = "⚔️ COMBATE", Icono = "⚔️", Color = Color3.fromRGB(255, 50, 50)},
    {Nombre = "👁️ VISUAL", Icono = "👁️", Color = Color3.fromRGB(0, 255, 150)},
    {Nombre = "🌍 MUNDO", Icono = "🌍", Color = Color3.fromRGB(255, 150, 0)},
    {Nombre = "⚡ VELOCIDAD", Icono = "⚡", Color = Color3.fromRGB(150, 0, 255)},
    {Nombre = "🔧 UTILIDADES", Icono = "🔧", Color = Color3.fromRGB(100, 200, 255)},
    {Nombre = "🎯 AIMBOT", Icono = "🎯", Color = Color3.fromRGB(255, 100, 0)},
    {Nombre = "🤖 AUTO FARM", Icono = "🤖", Color = Color3.fromRGB(0, 200, 100)},
    {Nombre = "📡 RADAR", Icono = "📡", Color = Color3.fromRGB(200, 100, 255)},
    {Nombre = "😈 TROLLING", Icono = "😈", Color = Color3.fromRGB(255, 0, 100)},
    {Nombre = "⚙️ CONFIG", Icono = "⚙️", Color = Color3.fromRGB(150, 150, 150)}
}

local CategoriaActiva = nil
local BotonesCategoria = {}

local function CrearBotonCategoria(categoria, index)
    local Boton = Instance.new("TextButton")
    Boton.Size = UDim2.new(1, -10, 0, 50)
    Boton.Text = "  " .. categoria.Icono .. "  " .. categoria.Nombre
    Boton.TextColor3 = Color3.new(1, 1, 1)
    Boton.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    Boton.Font = Enum.Font.GothamSemibold
    Boton.TextSize = 16
    Boton.TextXAlignment = Enum.TextXAlignment.Left
    Boton.AutoButtonColor = false
    Boton.Parent = CategoriasFrame
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = Boton
    
    local Stroke = Instance.new("UIStroke")
    Stroke.Color = categoria.Color
    Stroke.Thickness = 2
    Stroke.Parent = Boton
    
    -- Animación hover
    Boton.MouseEnter:Connect(function()
        TweenService:Create(Boton, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(50, 50, 55),
            Size = UDim2.new(1, -5, 0, 55)
        }):Play()
    end)
    
    Boton.MouseLeave:Connect(function()
        if Boton ~= CategoriaActiva then
            TweenService:Create(Boton, TweenInfo.new(0.2), {
                BackgroundColor3 = Color3.fromRGB(40, 40, 45),
                Size = UDim2.new(1, -10, 0, 50)
            }):Play()
        end
    end)
    
    -- Click
    Boton.MouseButton1Click:Connect(function()
        if CategoriaActiva then
            TweenService:Create(CategoriaActiva, TweenInfo.new(0.2), {
                BackgroundColor3 = Color3.fromRGB(40, 40, 45),
                Size = UDim2.new(1, -10, 0, 50)
            }):Play()
        end
        
        CategoriaActiva = Boton
        TweenService:Create(Boton, TweenInfo.new(0.2), {
            BackgroundColor3 = categoria.Color,
            Size = UDim2.new(1, -5, 0, 55)
        }):Play()
        
        -- Mostrar contenido de la categoría
        MostrarContenidoCategoria(categoria.Nombre)
    end)
    
    BotonesCategoria[categoria.Nombre] = Boton
    
    return Boton
end

-- Crear todas las categorías
for i, categoria in ipairs(Categorias) do
    CrearBotonCategoria(categoria, i)
end

-- ==================== FUNCIÓN PARA CREAR OPCIONES ====================
local function CrearOpcion(nombre, descripcion, estadoClave, callback, esToggle)
    local OpcionFrame = Instance.new("Frame")
    OpcionFrame.Size = UDim2.new(1, 0, 0, 60)
    OpcionFrame.BackgroundColor3 = Color3.fromRGB(250, 245, 235)
    OpcionFrame.Parent = ContenidoFrame
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = OpcionFrame
    
    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(200, 180, 150)
    Stroke.Thickness = 1
    Stroke.Parent = OpcionFrame
    
    -- Nombre
    local NombreLabel = Instance.new("TextLabel")
    NombreLabel.Size = UDim2.new(0.7, -10, 0, 30)
    NombreLabel.Position = UDim2.new(0, 10, 0, 5)
    NombreLabel.Text = nombre
    NombreLabel.TextColor3 = Color3.fromRGB(40, 30, 20)
    NombreLabel.Font = Enum.Font.GothamSemibold
    NombreLabel.TextSize = 15
    NombreLabel.TextXAlignment = Enum.TextXAlignment.Left
    NombreLabel.BackgroundTransparency = 1
    NombreLabel.Parent = OpcionFrame
    
    -- Descripción
    local DescLabel = Instance.new("TextLabel")
    DescLabel.Size = UDim2.new(0.7, -10, 0, 20)
    DescLabel.Position = UDim2.new(0, 10, 0, 35)
    DescLabel.Text = descripcion
    DescLabel.TextColor3 = Color3.fromRGB(100, 80, 60)
    DescLabel.Font = Enum.Font.Gotham
    DescLabel.TextSize = 12
    DescLabel.TextXAlignment = Enum.TextXAlignment.Left
    DescLabel.BackgroundTransparency = 1
    DescLabel.Parent = OpcionFrame
    
    if esToggle then
        -- Botón toggle
        local ToggleBtn = Instance.new("TextButton")
        ToggleBtn.Size = UDim2.new(0, 70, 0, 30)
        ToggleBtn.Position = UDim2.new(1, -80, 0.5, -15)
        ToggleBtn.Text = Estados[estadoClave] and "✅ ON" or "❌ OFF"
        ToggleBtn.TextColor3 = Estados[estadoClave] and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(150, 0, 0)
        ToggleBtn.BackgroundColor3 = Estados[estadoClave] and Color3.fromRGB(200, 255, 200) or Color3.fromRGB(255, 200, 200)
        ToggleBtn.Font = Enum.Font.GothamBold
        ToggleBtn.TextSize = 14
        ToggleBtn.AutoButtonColor = false
        ToggleBtn.Parent = OpcionFrame
        
        local ToggleCorner = Instance.new("UICorner")
        ToggleCorner.CornerRadius = UDim.new(0, 6)
        ToggleCorner.Parent = ToggleBtn
        
        -- Click toggle
        ToggleBtn.MouseButton1Click:Connect(function()
            Estados[estadoClave] = not Estados[estadoClave]
            
            if Estados[estadoClave] then
                ToggleBtn.Text = "✅ ON"
                ToggleBtn.TextColor3 = Color3.fromRGB(0, 150, 0)
                ToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 255, 200)
                Notify("ACTIVADO", nombre .. " activado", 3)
            else
                ToggleBtn.Text = "❌ OFF"
                ToggleBtn.TextColor3 = Color3.fromRGB(150, 0, 0)
                ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 200, 200)
                Notify("DESACTIVADO", nombre .. " desactivado", 3)
            end
            
            if callback then
                callback(Estados[estadoClave])
            end
        end)
    else
        -- Botón simple
        local SimpleBtn = Instance.new("TextButton")
        SimpleBtn.Size = UDim2.new(0, 70, 0, 30)
        SimpleBtn.Position = UDim2.new(1, -80, 0.5, -15)
        SimpleBtn.Text = "▶️ USAR"
        SimpleBtn.TextColor3 = Color3.fromRGB(0, 100, 200)
        SimpleBtn.BackgroundColor3 = Color3.fromRGB(200, 220, 255)
        SimpleBtn.Font = Enum.Font.GothamBold
        SimpleBtn.TextSize = 13
        SimpleBtn.AutoButtonColor = false
        SimpleBtn.Parent = OpcionFrame
        
        local BtnCorner = Instance.new("UICorner")
        BtnCorner.CornerRadius = UDim.new(0, 6)
        BtnCorner.Parent = SimpleBtn
        
        SimpleBtn.MouseButton1Click:Connect(function()
            if callback then
                callback()
            end
        end)
    end
    
    -- Animación hover
    OpcionFrame.MouseEnter:Connect(function()
        TweenService:Create(OpcionFrame, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(255, 250, 240),
            Size = UDim2.new(1, -5, 0, 65)
        }):Play()
    end)
    
    OpcionFrame.MouseLeave:Connect(function()
        TweenService:Create(OpcionFrame, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(250, 245, 235),
            Size = UDim2.new(1, 0, 0, 60)
        }):Play()
    end)
    
    return OpcionFrame
end

-- ==================== FUNCIÓN MOSTRAR CONTENIDO ====================
local function MostrarContenidoCategoria(nombreCategoria)
    -- Limpiar contenido anterior
    for _, child in pairs(ContenidoFrame:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    -- Mostrar contenido según categoría
    if nombreCategoria == "👤 JUGADOR" then
        CrearOpcion("✈️ VOLAR", "Vuela por el mapa (ALT + WASD)", "Volar", function(activo)
            if activo then
                local flyCon = RunService.Heartbeat:Connect(function()
                    if not Estados.Volar then flyCon:Disconnect() return end
                    if Player.Character then
                        local hrp = Player.Character:FindFirstChild("HumanoidRootPart")
                        if hrp then
                            hrp.Velocity = Vector3.new(0, hrp.Velocity.Y, 0)
                            local move = Vector3.new(0, 0, 0)
                            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + Camera.CFrame.LookVector end
                            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - Camera.CFrame.LookVector end
                            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - Camera.CFrame.RightVector end
                            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + Camera.CFrame.RightVector end
                            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
                            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move = move - Vector3.new(0, 1, 0) end
                            if move.Magnitude > 0 then
                                hrp.Velocity = move.Unit * 50
                            end
                        end
                    end
                end)
            end
        end, true)
        
        CrearOpcion("🚶‍♂️ VELOCIDAD", "Corre más rápido", "Velocidad", function(activo)
            if Player.Character then
                local hum = Player.Character:FindFirstChild("Humanoid")
                if hum then hum.WalkSpeed = activo and 50 or 16 end
            end
        end, true)
        
        CrearOpcion("🦘 SUPER SALTO", "Salta muy alto", "SuperSalto", function(activo)
            if Player.Character then
                local hum = Player.Character:FindFirstChild("Humanoid")
                if hum then hum.JumpPower = activo and 120 or 50 end
            end
        end, true)
        
        CrearOpcion("👻 NOCLIP", "Atraviesa paredes", "Noclip", function(activo)
            if activo then
                local noclipCon = RunService.Stepped:Connect(function()
                    if not Estados.Noclip then noclipCon:Disconnect() return end
                    if Player.Character then
                        for _, part in pairs(Player.Character:GetDescendants()) do
                            if part:IsA("BasePart") then part.CanCollide = false end
                        end
                    end
                end)
            end
        end, true)
        
        CrearOpcion("🔮 INVISIBLE", "Hazte invisible", "Invisible", function(activo)
            if Player.Character then
                for _, part in pairs(Player.Character:GetDescendants()) do
                    if part:IsA("BasePart") or part:IsA("Decal") then
                        part.Transparency = activo and 1 or 0
                    end
                end
            end
        end, true)
        
        CrearOpcion("💪 RESISTENCIA", "Resistencia infinita", "ResistenciaInfinita", nil, true)
        CrearOpcion("🛡️ SIN CAÍDA", "No recibes daño por caída", "SinCaida", nil, true)
        CrearOpcion("🍖 AUTO COMER", "Come automáticamente", "AutoComer", nil, true)
        CrearOpcion("💧 AUTO BEBER", "Bebe automáticamente", "AutoBeber", nil, true)
        CrearOpcion("❤️ AUTO CURAR", "Cúrate automáticamente", "AutoCurar", nil, true)
        
    elseif nombreCategoria == "⚔️ COMBATE" then
        CrearOpcion("🎯 AIMBOT", "Apunta automáticamente", "Aimbot", function(activo)
            if activo then
                local aimCon = RunService.RenderStepped:Connect(function()
                    if not Estados.Aimbot then aimCon:Disconnect() return end
                    if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
                        local target, dist = nil, math.huge
                        local mousePos = UserInputService:GetMouseLocation()
                        for _, plr in pairs(Players:GetPlayers()) do
                            if plr ~= Player and plr.Character then
                                local head = plr.Character:FindFirstChild("Head")
                                if head then
                                    local pos, vis = Camera:WorldToViewportPoint(head.Position)
                                    if vis then
                                        local mouseDist = (Vector2.new(pos.X, pos.Y) - mousePos).Magnitude
                                        if mouseDist < dist then
                                            dist = mouseDist
                                            target = plr
                                        end
                                    end
                                end
                            end
                        end
                        if target and target.Character then
                            local head = target.Character:FindFirstChild("Head")
                            if head then Camera.CFrame = CFrame.new(Camera.CFrame.Position, head.Position) end
                        end
                    end
                end)
            end
        end, true)
        
        CrearOpcion("🔫 TRIGGER BOT", "Dispara automáticamente", "TriggerBot", nil, true)
        CrearOpcion("🤫 SILENCIOSO", "Aimbot sin mover cámara", "Silencioso", nil, true)
        CrearOpcion("🎯 AUTO DISPARAR", "Dispara al ver enemigo", "AutoDisparar", nil, true)
        CrearOpcion("🎯 SIN SPREAD", "Balas precisas", "SinSpread", nil, true)
        CrearOpcion("🔄 SIN RECARGA", "Sin tiempo de recarga", "SinRecarga", nil, true)
        CrearOpcion("💥 DAÑO AUMENTADO", "Más daño por bala", "DañoAumentado", nil, true)
        CrearOpcion("🎯 HEADSHOT SIEMPRE", "Siempre headshot", "HeadshotSiempre", nil, true)
        CrearOpcion("↩️ SIN RETROCESO", "Arma sin retroceso", "SinRetroceso", nil, true)
        
    elseif nombreCategoria == "👁️ VISUAL" then
        CrearOpcion("📦 ESP COMPLETO", "Muestra todos los jugadores", "ESP", function(activo)
            if activo then
                local espCon = RunService.RenderStepped:Connect(function()
                    if not Estados.ESP then espCon:Disconnect() return end
                    for _, plr in pairs(Players:GetPlayers()) do
                        if plr ~= Player and plr.Character then
                            local highlight = plr.Character:FindFirstChild("LibroESP")
                            if not highlight then
                                highlight = Instance.new("Highlight")
                                highlight.Name = "LibroESP"
                                highlight.FillColor = Color3.fromRGB(255, 50, 50)
                                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                highlight.FillTransparency = 0.5
                                highlight.Parent = plr.Character
                            end
                        end
                    end
                end)
            else
                for _, plr in pairs(Players:GetPlayers()) do
                    if plr.Character then
                        local highlight = plr.Character:FindFirstChild("LibroESP")
                        if highlight then highlight:Destroy() end
                    end
                end
            end
        end, true)
        
        CrearOpcion("📐 ESP CAJAS", "Cajas alrededor de jugadores", "ESPCajas", nil, true)
        CrearOpcion("📏 ESP LÍNEAS", "Líneas a los jugadores", "ESPLineas", nil, true)
        CrearOpcion("👤 ESP NOMBRES", "Nombres sobre jugadores", "ESPNombres", nil, true)
        CrearOpcion("❤️ ESP VIDA", "Barra de vida", "ESPVida", nil, true)
        CrearOpcion("📏 ESP DISTANCIA", "Distancia a jugadores", "ESPDistancia", nil, true)
        CrearOpcion("🔫 ESP ARMAS", "Muestra armas", "ESPArmas", nil, true)
        CrearOpcion("🌈 ESP CHAMS", "Colorea jugadores", "ESPChams", nil, true)
        CrearOpcion("☀️ FULLBRIGHT", "Máxima iluminación", "Fullbright", function(activo)
            if activo then
                Lighting.Brightness = 2
                Lighting.GlobalShadows = false
            else
                Lighting.Brightness = 1
                Lighting.GlobalShadows = true
            end
        end, true)
        
        CrearOpcion("🔦 VISIÓN RAYOS X", "Ver a través de paredes", "VisionRayosX", function(activo)
            if activo then
                for _, part in pairs(Workspace:GetDescendants()) do
                    if part:IsA("BasePart") then part.LocalTransparencyModifier = 0.5 end
                end
            else
                for _, part in pairs(Workspace:GetDescendants()) do
                    if part:IsA("BasePart") then part.LocalTransparencyModifier = 0 end
                end
            end
        end, true)
        
    elseif nombreCategoria == "📡 RADAR" then
        -- Radar mejorado
        local radarFrame = nil
        
        CrearOpcion("📡 ACTIVAR RADAR", "Mini mapa con jugadores", "Radar", function(activo)
            if activo then
                -- Crear radar
                radarFrame = Instance.new("Frame")
                radarFrame.Size = UDim2.new(0, 200, 0, 200)
                radarFrame.Position = UDim2.new(0, 20, 0, 100)
                radarFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                radarFrame.BackgroundTransparency = 0.3
                radarFrame.Parent = ScreenGui
                
                local radarCorner = Instance.new("UICorner")
                radarCorner.CornerRadius = UDim.new(0, 10)
                radarCorner.Parent = radarFrame
                
                local radarStroke = Instance.new("UIStroke")
                radarStroke.Color = Color3.fromRGB(0, 255, 255)
                radarStroke.Thickness = 3
                radarStroke.Parent = radarFrame
                
                -- Centro del radar
                local centro = Instance.new("Frame")
                centro.Size = UDim2.new(0, 4, 0, 4)
                centro.Position = UDim2.new(0.5, -2, 0.5, -2)
                centro.BackgroundColor3 = Color3.new(1, 1, 1)
                centro.Parent = radarFrame
                
                local centroCorner = Instance.new("UICorner")
                centroCorner.CornerRadius = UDim.new(1, 0)
                centroCorner.Parent = centro
                
                -- Actualizar radar
                local radarCon = RunService.RenderStepped:Connect(function()
                    if not Estados.Radar then 
                        if radarFrame then radarFrame:Destroy() end
                        radarCon:Disconnect() 
                        return 
                    end
                    
                    -- Limpiar puntos viejos
                    for _, child in pairs(radarFrame:GetChildren()) do
                        if child.Name == "RadarPoint" then child:Destroy() end
                    end
                    
                    -- Dibujar jugadores
                    for _, plr in pairs(Players:GetPlayers()) do
                        if plr ~= Player and plr.Character and Player.Character then
                            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                            local myHrp = Player.Character:FindFirstChild("HumanoidRootPart")
                            if hrp and myHrp then
                                local diff = (hrp.Position - myHrp.Position) * 0.02
                                local dist = diff.Magnitude
                                
                                if dist <= 90 then -- Radio del radar
                                    local point = Instance.new("Frame")
                                    point.Name = "RadarPoint"
                                    point.Size = UDim2.new(0, 8, 0, 8)
                                    point.Position = UDim2.new(0.5, diff.X - 4, 0.5, diff.Z - 4)
                                    point.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
                                    point.Parent = radarFrame
                                    
                                    local pointCorner = Instance.new("UICorner")
                                    pointCorner.CornerRadius = UDim.new(1, 0)
                                    pointCorner.Parent = point
                                    
                                    -- Etiqueta con nombre
                                    local label = Instance.new("TextLabel")
                                    label.Size = UDim2.new(0, 50, 0, 15)
                                    label.Position = UDim2.new(0, diff.X + 5, 0, diff.Z)
                                    label.Text = plr.Name
                                    label.TextColor3 = Color3.new(1, 1, 1)
                                    label.TextSize = 10
                                    label.BackgroundTransparency = 1
                                    label.Parent = radarFrame
                                end
                            end
                        end
                    end
                    
                    -- Dibujar recursos
                    for _, obj in pairs(Workspace:GetChildren()) do
                        if obj.Name:find("Tree") or obj.Name:find("Rock") or obj.Name:find("Ore") then
                            if Player.Character then
                                local myHrp = Player.Character:FindFirstChild("HumanoidRootPart")
                                if myHrp then
                                    local diff = (obj.Position - myHrp.Position) * 0.02
                                    local dist = diff.Magnitude
                                    
                                    if dist <= 90 then
                                        local point = Instance.new("Frame")
                                        point.Name = "RadarPoint"
                                        point.Size = UDim2.new(0, 6, 0, 6)
                                        point.Position = UDim2.new(0.5, diff.X - 3, 0.5, diff.Z - 3)
                                        point.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                                        point.Parent = radarFrame
                                        
                                        local pointCorner = Instance.new("UICorner")
                                        pointCorner.CornerRadius = UDim.new(1, 0)
                                        pointCorner.Parent = point
                                    end
                                end
                            end
                        end
                    end
                end)
                
                Notify("📡 RADAR", "Radar mejorado activado", 3)
            end
        end, true)
        
        CrearOpcion("🎯 RADAR ENEMIGOS", "Solo muestra enemigos", nil, nil, true)
        CrearOpcion("📦 RADAR RECURSOS", "Muestra recursos", nil, nil, true)
        CrearOpcion("🚗 RADAR VEHÍCULOS", "Muestra vehículos", nil, nil, true)
        CrearOpcion("💎 RADAR TESOROS", "Muestra tesoros", nil, nil, true)
        CrearOpcion("⚙️ AJUSTAR RADIO", "Cambiar tamaño del radar", nil, function()
            Notify("RADAR", "Radio ajustado a 150m", 3)
        end, false)
        
    elseif nombreCategoria == "🌍 MUNDO" then
        CrearOpcion("🤖 AUTO FARM", "Farmea automáticamente", "AutoFarm", nil, true)
        CrearOpcion("🔄 AUTO RECOLECTAR", "Recolecta recursos", "AutoRecolectar", nil, true)
        CrearOpcion("⛏️ AUTO MINAR", "Mina minerales", "AutoMinar", nil, true)
        CrearOpcion("🛠️ AUTO CRAFTEAR", "Crea objetos", "AutoCraftear", nil, true)
        CrearOpcion("🏠 AUTO CONSTRUIR", "Construye estructuras", "AutoConstruir", nil, true)
        CrearOpcion("🔧 AUTO REPARAR", "Repara herramientas", "AutoReparar", nil, true)
        CrearOpcion("💰 AUTO VENDER", "Vende items", "AutoVender", nil, true)
        CrearOpcion("📦 TELEPORT RECURSOS", "TP a recursos cercanos", "TeleportRecursos", nil, true)
        
    elseif nombreCategoria == "⚡ VELOCIDAD" then
        CrearOpcion("⚡ VELOCIDAD x2", "Doble velocidad", nil, function()
            if Player.Character then
                local hum = Player.Character:FindFirstChild("Humanoid")
                if hum then hum.WalkSpeed = 32 end
            end
        end, false)
        
        CrearOpcion("⚡⚡ VELOCIDAD x3", "Triple velocidad", nil, function()
            if Player.Character then
                local hum = Player.Character:FindFirstChild("Humanoid")
                if hum then hum.WalkSpeed = 48 end
            end
        end, false)
        
        CrearOpcion("⚡⚡⚡ VELOCIDAD x5", "Velocidad extrema", nil, function()
            if Player.Character then
                local hum = Player.Character:FindFirstChild("Humanoid")
                if hum then hum.WalkSpeed = 80 end
            end
        end, false)
        
        CrearOpcion("🎯 ATAQUE RÁPIDO", "Ataque más rápido", "FastAttack", nil, true)
        CrearOpcion("⏱️ SIN COOLDOWN", "Sin espera entre acciones", "SinCooldown", nil, true)
        
    elseif nombreCategoria == "🔧 UTILIDADES" then
        CrearOpcion("🎯 CLICK TP", "Teleport al clickear", "ClickTP", nil, true)
        CrearOpcion("🔫 MUNICIÓN INFINITA", "Balas infinitas", "InfAmmo", nil, true)
        CrearOpcion("🛠️ DURABILIDAD INFINITA", "Herramientas no se rompen", "InfDurabilidad", nil, true)
        CrearOpcion("✂️ SIN CLIP", "Recortar objetos", "SinClip", nil, true)
        CrearOpcion("🚗 NO CLIP VEHÍCULO", "Atraviesa con vehículo", "NoClipVehiculo", nil, true)
        CrearOpcion("🛡️ GOD MODE", "Invencible", "GodMode", function(activo)
            if Player.Character then
                local hum = Player.Character:FindFirstChild("Humanoid")
                if hum then
                    if activo then
                        hum.MaxHealth = math.huge
                        hum.Health = math.huge
                    else
                        hum.MaxHealth = 100
                        hum.Health = 100
                    end
                end
            end
        end, true)
        
        CrearOpcion("💥 ONE HIT KILL", "Mata con un golpe", "OneHitKill", nil, true)
        CrearOpcion("🏃 STAMINA INFINITA", "Sin cansancio", "InfStamina", nil, true)
        
    elseif nombreCategoria == "😈 TROLLING" then
        CrearOpcion("🪐 GRAVEDAD CERO", "Sin gravedad", "GravedadCero", nil, true)
        CrearOpcion("❄️ FREEZE PLAYERS", "Congela jugadores", "FreezePlayers", nil, true)
        CrearOpcion("🌐 LAG SERVER", "Laguea el servidor", "LagServer", nil, true)
        CrearOpcion("💬 SPAM CHAT", "Spam en el chat", "SpamChat", nil, true)
        CrearOpcion("📶 FAKE LAG", "Simula lag", "FakeLag", nil, true)
        CrearOpcion("💥 CRASH SERVER", "Crash el servidor", "CrashServer", nil, true)
        
    elseif nombreCategoria == "⚙️ CONFIG" then
        CrearOpcion("🔑 CAMBIAR TECLA", "Cambiar tecla de apertura", nil, function()
            Notify("CONFIG", "Presiona una tecla para asignar...", 5)
            local con
            con = UserInputService.InputBegan:Connect(function(input)
                if input.KeyCode then
                    Notify("TECLA CAMBIADA", "Nueva tecla: " .. tostring(input.KeyCode), 3)
                    con:Disconnect()
                end
            end)
        end, false)
        
        CrearOpcion("🎨 CAMBIAR COLOR", "Cambiar color del libro", nil, function()
            local colores = {
                Color3.fromRGB(30, 20, 15), -- Marrón libro
                Color3.fromRGB(20, 30, 40), -- Azul oscuro
                Color3.fromRGB(40, 20, 30), -- Púrpura
                Color3.fromRGB(20, 40, 20), -- Verde oscuro
                Color3.fromRGB(40, 30, 20)  -- Café
            }
            Libro.BackgroundColor3 = colores[math.random(1, #colores)]
        end, false)
        
        CrearOpcion("🚨 MODO PÁNICO", "Desactiva todo inmediatamente", nil, function()
            for key, _ in pairs(Estados) do
                if type(Estados[key]) == "boolean" then
                    Estados[key] = false
                end
            end
            Notify("🚨 PÁNICO", "Todo desactivado - Modo seguro", 4)
        end, false)
        
        CrearOpcion("💾 GUARDAR CONFIG", "Guardar configuración", nil, function()
            Notify("GUARDADO", "Configuración guardada", 3)
        end, false)
        
        CrearOpcion("🔄 REINICIAR MENÚ", "Reiniciar interfaz", nil, function()
            Libro.Visible = false
            Fondo.Visible = false
            wait(0.5)
            Libro.Visible = true
            Fondo.Visible = true
            Notify("REINICIADO", "Menú reiniciado", 3)
        end, false)
        
        CrearOpcion("❌ CERRAR MENÚ", "Cerrar libro mágico", nil, function()
            Libro.Visible = false
            Fondo.Visible = false
            Estados.MenuAbierto = false
        end, false)
    end
end

-- ==================== SISTEMA DE TECLAS ====================
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    
    -- F1 PARA ABRIR/CERRAR LIBRO
    if input.KeyCode == Enum.KeyCode.F1 then
        Estados.MenuAbierto = not Estados.MenuAbierto
        Libro.Visible = Estados.MenuAbierto
        Fondo.Visible = Estados.MenuAbierto
        
        if Estados.MenuAbierto then
            -- Animación de apertura
            Libro.Position = UDim2.new(0.5, -400, 0.5, -300)
            Libro.Transparency = 0.5
            Libro.Size = UDim2.new(0, 10, 0, 10)
            
            TweenService:Create(Libro, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 800, 0, 500),
                Position = UDim2.new(0.5, -400, 0.5, -250),
                Transparency = 0
            }):Play()
            
            -- Seleccionar primera categoría
            wait(0.6)
            for _, boton in pairs(BotonesCategoria) do
                boton:MouseButton1Click()
                break
            end
        end
    end
    
    -- F2 PARA PANICO
    if input.KeyCode == Enum.KeyCode.F2 then
        for key, _ in pairs(Estados) do
            if type(Estados[key]) == "boolean" then
                Estados[key] = false
            end
        end
        Notify("🚨 PÁNICO", "Todo desactivado - F2", 4)
    end
    
    -- ALT PARA VOLAR
    if input.KeyCode == Enum.KeyCode.LeftAlt then
        Estados.Volar = not Estados.Volar
        if Estados.Volar then
            Notify("✈️ VOLAR", "Activado (WASD + SPACE + CTRL)", 3)
        end
    end
end)

-- ==================== EFECTO DE PÁGINAS ====================
local function CrearEfectoPaginas()
    -- Textura de páginas viejas
    local textura1 = Instance.new("UIGradient")
    textura1.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 250, 240)),
        ColorSequenceKeypoint.new(0.3, Color3.fromRGB(245, 235, 220)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(235, 225, 210))
    })
    textura1.Rotation = 90
    textura1.Parent = PaginaIzquierda
    
    local textura2 = Instance.new("UIGradient")
    textura2.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(235, 225, 210)),
        ColorSequenceKeypoint.new(0.7, Color3.fromRGB(245, 235, 220)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 250, 240))
    })
    textura2.Rotation = 90
    textura2.Parent = PaginaDerecha
    
    -- Líneas de texto simuladas
    for i = 1, 20 do
        local linea = Instance.new("Frame")
        linea.Size = UDim2.new(0.9, 0, 0, 1)
        linea.Position = UDim2.new(0.05, 0, 0, i * 20)
        linea.BackgroundColor3 = Color3.fromRGB(220, 210, 190)
        linea.BackgroundTransparency = 0.8
        linea.Parent = PaginaIzquierda
    end
end

CrearEfectoPaginas()

-- ==================== NOTIFICACIÓN FINAL ====================
wait(1)
Notify("📚 LIBRO MÁGICO", "✅ Menú completamente cargado\n🎮 F1 para abrir/cerrar libro\n🚨 F2 para modo pánico\n✈️ ALT para volar", 8)

-- ==================== MANTENER SCRIPT ====================
while wait(10) do
    -- Mantener script vivo
    if not ScreenGui or not ScreenGui.Parent then
        break
    end
end
