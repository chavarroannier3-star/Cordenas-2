-- Servicios de Roblox
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Button = script.Parent

-- ** IMPORTANTE: Función para copiar al portapapeles **
-- Para copiar texto al portapapeles del usuario, Roblox requiere un evento
-- especial llamado SetClipboard. Solo funciona en LocalScripts.
local function CopyToClipboard(textToCopy)
    -- Si estamos en modo de juego (no en Studio), usamos SetClipboard
    if not RunService:IsStudio() then
        pcall(function()
            -- El cliente de Roblox tiene acceso a esta función global
            setclipboard(textToCopy)
        end)
    else
        -- En Studio, solo imprimimos, ya que setclipboard puede no estar disponible
        warn("No se puede copiar al portapapeles en Studio. Coordenadas impresas a continuación:")
    end
end

-- Función principal que se ejecuta al hacer clic
local function onButtonClicked()
    local Character = LocalPlayer.Character
    
    if not Character then
        print("Esperando a que el personaje cargue...")
        Button.Text = "Cargando..."
        return
    end

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    if not HumanoidRootPart then
        print("Error: HumanoidRootPart no encontrada.")
        Button.Text = "Error"
        return
    end

    -- 1. Obtener la posición exacta
    local Position = HumanoidRootPart.Position

    -- 2. Formatear la coordenada para usarla en un script (X, Y, Z)
    -- Usamos string.format con %.4f para obtener alta precisión
    local formattedText = string.format("%.4f, %.4f, %.4f", 
        Position.X, 
        Position.Y, 
        Position.Z
    )

    -- 3. Mensaje completo para la Consola (Output)
    local consoleMessage = "📍 Coordenadas Guardadas: " .. formattedText

    -- 4. Copiar al Portapapeles y Notificar
    CopyToClipboard(formattedText)
    print(consoleMessage)

    -- 5. Actualizar el texto del botón brevemente
    Button.Text = "¡Copiado!"
    task.wait(1.5)
    Button.Text = "Guardar Posición"
end

-- Configuración inicial del botón
Button.Text = "Guardar Posición"
Button.MouseButton1Click:Connect(onButtonClicked)
