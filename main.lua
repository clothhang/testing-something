
function distance(x1, y1, x2, y2)
    local dx = x2 - x1
    local dy = y2 - y1
    return math.sqrt(dx^2 + dy^2)
end


function love.load()
    Class = require("engine stuff/class")
    creatureObject = require("engine stuff.creature")
    foodObject = require("engine stuff.food")


    creaturesTable = {}
    foodTable = {}

    addFood()
    addCreature()
end

function addFood()
    table.insert(foodTable, foodObject("Food", love.math.random(0, love.graphics.getWidth()), love.math.random(0, love.graphics.getHeight())))
end

function addCreature()
    table.insert(creaturesTable, creatureObject("Bobington", love.math.random(0, love.graphics.getWidth()), love.math.random(0, love.graphics.getHeight())))
end

function love.update(dt)

    for i, creature in ipairs(creaturesTable) do

        if creature.dead then
            table.remove(creaturesTable, i)
        else
            creature:update(dt)
        end
    end

    for i, food in ipairs(foodTable) do
        --food:update(dt)
    end
end

function love.draw()

    for i, creature in ipairs(creaturesTable) do
        creature:draw()

    end

    for i, food in ipairs(foodTable) do
        food:draw()
    end
end