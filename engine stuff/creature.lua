local creature = Class:extend("creature")
print("Creature class loaded")
function creature:new(name, x, y)
    self.name = name
    self.x = x
    self.timer = 0
    self.age = 0
    self.y = y
    self.dead = false
    self.genes = {}
    self.vitals = {}
    self:setupGenes( ) 
end

function creature:setupGenes()
    -- Initialize genes here
    self.genes = {
        speed = 1,
        size = 1,
        vision = 1,
        foodCapacity = 1,
        deathOddsPerYear = 0,
        deathOddsYearlyModifier = 0.21234235
    }
end

function creature:update(dt)
    self:handleVitals()
    self.timer = self.timer + (not self.dead and  dt or 0)
    if self.timer > 0.1 then
        self.timer = 0
        self:ageFunction()
    end
end

function creature:ageFunction()
    self.age = self.age+1
    print("Age: " .. self.age)
    print("Death odds: " .. self.genes.deathOddsPerYear   +  self.genes.deathOddsYearlyModifier * self.age)
    
    
    local deathOdds = self.genes.deathOddsPerYear+(self.genes.deathOddsYearlyModifier*self.age)
    if love.math.random(1, 100) <= deathOdds and love.math.random(1, 100) <= deathOdds then -- has to do it twice to die 
        self:die()
    end


end

function creature:die()
    self.dead = true
    print("im fucking dead")
end

function creature:reporoduce() -- will be asexual for now cuz crossing over will probably be hard to simulate idk 

end

function creature:tryToSeeFood(foodTable)
    for i, food in foodTable do
        if distance(self.x, self.y, food.x, food.y) <= self.genes.vision then -- this creature can see this food. it remembers this and wants to eat it
        self.currentFoodTarget = {x = food.x, y = food.y}
    end
end

function creature:handleVitals()

end

function creature:draw()
    love.graphics.print(self.age .. (self.dead and "im fucking dead" or ""), self.x, self.y)
    love.graphics.circle("line", self.x, self.y, 5*self.genes.size)
end


return creature

