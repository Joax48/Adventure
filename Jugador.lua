anim8=require 'Librerias/anim8'
wf=require 'Librerias/windfield'

Jugador={}
function Jugador:load()
    self.x=1000
    self.y=200
    self.width=20
    self.height=60
   self.velocidad=2

    self.physics={}
   

    self.Hoja=love.graphics.newImage( 'Imagenes/Jugador3.png')
    self.grid=anim8.newGrid(24,32,self.Hoja:getWidth(),self.Hoja:getHeight())

    

    self.animaciones = { }
    self.animaciones.abajo=anim8.newAnimation(self.grid('1-8',1),0.1)
    self.animaciones.arriba=anim8.newAnimation(self.grid('1-8',2),0.1)
    self.animaciones.izquierda=anim8.newAnimation(self.grid('1-8',3),0.1)
    self.animaciones.derecha=anim8.newAnimation(self.grid('1-8',4),0.1)
    self.anim=self.animaciones.arriba
end

    function Jugador:update(dt)
      self:movimiento(dt)
    end

    function Jugador:movimiento(dt)
        local movimiento=false
        local vx=0
        local vy=0
      
          if love.keyboard.isDown("right") then
              self.x=self.x + self.velocidad
              self.anim=self.animaciones.derecha
              movimiento=true
          
          end
      
          if love.keyboard.isDown("left") then
            self.x=self.x - self.velocidad
              self.anim=self.animaciones.izquierda
              movimiento=true
          end
      
          if love.keyboard.isDown("down") then
            self.y=self.y + self.velocidad
              self.anim=self.animaciones.abajo
              movimiento=true
          end
      
          if love.keyboard.isDown("up") then
            self.y=self.y - self.velocidad
              self.anim=self.animaciones.arriba
              movimiento=true
          end
      
          if movimiento==false then
              self.anim:gotoFrame(1)
          end    
         
          self.anim:update(dt)
    end


    function Jugador:beginContact(a,b,collision)

    end
    
    function Jugador:endContact(a,b,collision)
    
    end
    function Jugador:draw()
        self.anim:draw(self.Hoja,self.x,self.y,nil,2,nil,12,17)
    end