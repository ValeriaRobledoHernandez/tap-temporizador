display.setStatusBar(display.HiddenStatusBar)

local puntuacion = 0
local velocidad = 2
local direccionX = 1
local direccionY = 1
local juegoActivo = true
local tiempo = 10

local fondo = display.newImageRect("fondo.jpg", display.contentWidth, display.contentHeight)
fondo.x = display.contentCenterX
fondo.y = display.contentCenterY

local marcador = display.newText("Puntos: 0", display.contentCenterX, 40, native.systemFont, 30)
marcador:setFillColor(1, 1, 1)

local temporizador = display.newText("Tiempo: " .. tiempo, display.contentCenterX, 80, native.systemFont, 30)
temporizador:setFillColor(1, 1, 1)

local circulo = display.newImageRect("circulo.png", 80, 80)
circulo.x = math.random(80, display.contentWidth - 80)
circulo.y = math.random(80, display.contentHeight - 80)

local function moverCirculo(event)
    if juegoActivo then
        circulo.x = circulo.x + (velocidad * direccionX)
        circulo.y = circulo.y + (velocidad * direccionY)
        if circulo.x >= display.contentWidth - 40 or circulo.x <= 40 then
            direccionX = -direccionX
        end
        if circulo.y >= display.contentHeight - 40 or circulo.y <= 40 then
            direccionY = -direccionY
        end
    end
end

local function tocarCirculo(event)
    if event.phase == "began" and juegoActivo then
        puntuacion = puntuacion + 1
        marcador.text = "Puntos: " .. puntuacion
        circulo.x = math.random(80, display.contentWidth - 80)
        circulo.y = math.random(80, display.contentHeight - 80)
        if puntuacion % 10 == 0 then
            velocidad = velocidad + 1
        end
    end
end

local function reducirTiempo()
    if juegoActivo then
        tiempo = tiempo - 1
        temporizador.text = "Tiempo: " .. tiempo
        if tiempo <= 0 then
            juegoActivo = false
            -- Aquí se detiene el loop
            Runtime:removeEventListener("enterFrame", moverCirculo)
            circulo:removeEventListener("touch", tocarCirculo)
            local gameOver = display.newText("GAME OVER", display.contentCenterX, display.contentCenterY, native.systemFont, 50)
            gameOver:setFillColor(1, 0, 0)
        end
    end
end

Runtime:addEventListener("enterFrame", moverCirculo)
circulo:addEventListener("touch", tocarCirculo)
timer.performWithDelay(1000, reducirTiempo, 0)
