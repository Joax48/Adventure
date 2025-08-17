camara=require 'Librerias/camera'
cam=camara()
local sti=require 'Librerias/sti'
require("Jugador")
require("Spike")

love.graphics.setDefaultFilter("nearest","nearest")

function love.load()
mapa=sti('map/mapa2..lua')
mundo=love.physics.newWorld(0,0)
mundo:setCallbacks(beginContact,endContact)
Jugador:load()
Coin.new(300, 200)
	Coin.new(400, 200)
	Coin.new(500, 100)
   
end

function love.update(dt)
Jugador:update(dt)
cam:lookAt(1000,200) 
Coin.updateAll(dt)

end

function love.draw()
    cam:attach()
mapa:draw(0,0,2)
Jugador:draw()
cam:detach()
Coin.drawAll()

end
function beginContact(a,b,collision)
     Jugador:beginContact(a,b,collision)
     if Coin.beginContact(a, b, collision) then return end
     if Spike.beginContact(a, b, collision) then return end

end

function endContact(a,b,collision)
   Jugador:endContact(a,b,collision)

end