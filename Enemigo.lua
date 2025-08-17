Enemy = {}
Enemy.__index = Enemy
ActiveEnemys = {}

function Enemy.new(x,y,type)
   local instance = setmetatable({}, Enemy)
   instance.x = x
   instance.y = y
   instance.img = love.graphics.newImage("Imagenes/heart.png")
   instance.width = instance.img:getWidth()
   instance.height = instance.img:getHeight()
   instance.scaleX = 1
   instance.randomTimeOffset = math.random(0, 100)
   instance.toBeRemoved = false
   instance.physics = {}
  
   table.insert(ActiveEnemys, instance)
end

function Enemy:remove()
   for i,instance in ipairs(ActiveEnemys) do
      if instance == self then
         Player:incrementEnemys()
         print(Player.Enemys)
         self.physics.body:destroy()
         table.remove(ActiveEnemys, i)
      end
   end
end

function Enemy:update(dt)
   
   self:checkRemove()
end

function Enemy:checkRemove()
   if self.toBeRemoved then
      self:remove()
   end
end


function Enemy:draw()
   love.graphics.draw(self.img, self.x, self.y, 0, self.scaleX, 1, self.width / 2, self.height / 2)
end

function Enemy.updateAll(dt)
   for i,instance in ipairs(ActiveEnemys) do
      instance:update(dt)
   end
end

function Enemy.drawAll()
   for i,instance in ipairs(ActiveEnemys) do
      instance:draw()
   end
end
function Enemy.beginContact(a, b, collision)
    for i,instance in ipairs(ActiveEnemys) do
       if a == instance.physics.fixture or b == instance.physics.fixture then
          if a == Player.physics.fixture or b == Player.physics.fixture then
             instance.toBeRemoved = true
             return true
          end
       end
    end
 end