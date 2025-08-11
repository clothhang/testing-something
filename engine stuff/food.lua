local food = Class:extend("food")

function food:new(name, x, y)
    self.name = name or "Food"
    self.x = x or 0
    self.y = y or 0
end

function food:draw()
    love.graphics.circle("fill", self.x, self.y, 5)
end

return food