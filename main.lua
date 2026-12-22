
-- SKY JUMPER
-- Made with Lua + LÖVE for Hack Club Cupid

local cupid = require("cupid")

local W, H = 800, 600

local player
local platforms = {}
local coins = {}
local clouds = {}

local cameraY = 0
local highestY = 0
local score = 0
local coinCount = 0
local gameOver = false

local gravity = 1450
local jumpPower = -680
local moveSpeed = 360

local function random(a, b)
    return love.math.random(a, b)
end

-- Create a platform
local function createPlatform(x, y, width)
    local p = {
        x = x,
        y = y,
        w = width or random(105, 145),
        h = 20
    }

    table.insert(platforms, p)

    if random(1, 100) <= 65 then
        table.insert(coins, {
            x = x + p.w / 2,
            y = y - 38,
            collected = false
        })
    end
end

-- Reset game
local function resetGame()
    platforms = {}
    coins = {}

    cameraY = 0
    score = 0
    coinCount = 0
    highestY = 480
    gameOver = false

    player = {
        x = 382,
        y = 480,
        w = 36,
        h = 42,
        vx = 0,
        vy = jumpPower
    }

    createPlatform(320, 550, 160)

    local previousX = 320

    for i = 1, 12 do
        local y = 550 - i * 85

        local x = previousX + random(-160, 160)
        x = math.max(20, math.min(W - 150, x))

        createPlatform(x, y)

        previousX = x
    end
end

-- Load game
function love.load()
    love.window.setTitle("SKY JUMPER")
    love.window.setMode(W, H)

    love.math.setRandomSeed(os.time())

    -- Create clouds
    for i = 1, 20 do
        table.insert(clouds, {
            x = random(0, W),
            y = random(0, H),
            size = random(20, 42)
        })
    end

    resetGame()
end

-- Draw cloud
local function drawCloud(x, y, s)
    love.graphics.setColor(1, 1, 1, 0.85)

    love.graphics.circle("fill", x, y, s * 0.55)
    love.graphics.circle("fill", x + s * 0.5, y - s * 0.2, s * 0.65)
    love.graphics.circle("fill", x + s, y, s * 0.55)

    love.graphics.rectangle(
        "fill",
        x - s * 0.1,
        y,
        s * 1.2,
        s * 0.35
    )
end

-- Draw player

    
-- Cute Bunny Player 🐰
local function drawPlayer()
    local x = player.x
    local y = player.y - cameraY

    -- Shadow
    love.graphics.setColor(0.2, 0.35, 0.5, 0.18)
    love.graphics.ellipse("fill", x + 18, y + 43, 19, 4)

    -- Back ears
    love.graphics.setColor(1, 0.96, 0.94)
    love.graphics.ellipse("fill", x + 9, y + 3, 6, 17)
    love.graphics.ellipse("fill", x + 27, y + 3, 6, 17)

    -- Pink inner ears
    love.graphics.setColor(1, 0.55, 0.7)
    love.graphics.ellipse("fill", x + 9, y + 3, 3, 11)
    love.graphics.ellipse("fill", x + 27, y + 3, 3, 11)

    -- Bunny body
    love.graphics.setColor(1, 0.97, 0.95)
    love.graphics.ellipse("fill", x + 18, y + 31, 15, 13)

    -- Head
    love.graphics.setColor(1, 0.99, 0.96)
    love.graphics.circle("fill", x + 18, y + 17, 16)

    -- Eyes
    love.graphics.setColor(0.18, 0.15, 0.2)
    love.graphics.circle("fill", x + 12, y + 16, 2.2)
    love.graphics.circle("fill", x + 24, y + 16, 2.2)

    -- Eye shine
    love.graphics.setColor(1, 1, 1)
    love.graphics.circle("fill", x + 12.5, y + 15.5, 0.8)
    love.graphics.circle("fill", x + 24.5, y + 15.5, 0.8)

    -- Pink cheeks
    love.graphics.setColor(1, 0.62, 0.72, 0.8)
    love.graphics.ellipse("fill", x + 7, y + 22, 4, 2.5)
    love.graphics.ellipse("fill", x + 29, y + 22, 4, 2.5)

    -- Nose
    love.graphics.setColor(1, 0.48, 0.65)
    love.graphics.circle("fill", x + 18, y + 22, 2)

    -- Mouth
    love.graphics.setColor(0.35, 0.2, 0.25)
    love.graphics.arc(
        "line", "open",
        x + 18, y + 23, 3,
        0.2, math.pi - 0.2
    )

    -- Pink bow
    love.graphics.setColor(1, 0.3, 0.58)
    love.graphics.polygon(
        "fill",
        x + 18, y + 7,
        x + 10, y + 3,
        x + 11, y + 12
    )
    love.graphics.polygon(
        "fill",
        x + 18, y + 7,
        x + 25, y + 3,
        x + 24, y + 12
    )
    love.graphics.circle("fill", x + 18, y + 7, 2.5)

    -- Little feet
    love.graphics.setColor(1, 0.65, 0.78)
    love.graphics.ellipse("fill", x + 10, y + 41, 8, 4)
    love.graphics.ellipse("fill", x + 26, y + 41, 8, 4)

    -- Feet shine
    love.graphics.setColor(1, 0.9, 0.92)
    love.graphics.circle("fill", x + 10, y + 40, 1.5)
    love.graphics.circle("fill", x + 26, y + 40, 1.5)
end

    

  
   

-- Draw platform
local function drawPlatform(p)
    local y = p.y - cameraY

    -- Platform shadow
    love.graphics.setColor(0.15, 0.4, 0.35, 0.2)
    love.graphics.rectangle(
        "fill", p.x, y + 8, p.w, p.h, 10, 10
    )

    -- Main platform
    love.graphics.setColor(0.22, 0.68, 0.35)
    love.graphics.rectangle(
        "fill", p.x, y, p.w, p.h, 10, 10
    )

    -- Grass
    love.graphics.setColor(0.48, 0.94, 0.38)
    love.graphics.rectangle(
        "fill", p.x, y, p.w, 8, 8, 8
    )
end

-- Update game
function love.update(dt)
    if gameOver then
        return
    end

    -- Movement
    player.vx = 0

    if love.keyboard.isDown("left", "a") then
        player.vx = -moveSpeed
    end

    if love.keyboard.isDown("right", "d") then
        player.vx = moveSpeed
    end

    player.x = player.x + player.vx * dt

    -- Screen boundaries
    player.x = math.max(
        0,
        math.min(W - player.w, player.x)
    )

    -- Gravity and jumping
    local oldBottom = player.y + player.h

    player.vy = player.vy + gravity * dt
    player.y = player.y + player.vy * dt

    local newBottom = player.y + player.h

    -- Platform collision
    if player.vy > 0 then
        for _, p in ipairs(platforms) do
            local hitX =
                player.x + player.w > p.x and
                player.x < p.x + p.w

            local hitY =
                oldBottom <= p.y and
                newBottom >= p.y

            if hitX and hitY then
                player.y = p.y - player.h
                player.vy = jumpPower
            end
        end
    end

    -- Camera follows player
    if player.y - cameraY < 220 then
        cameraY = player.y - 220
    end

    -- Highest point
    if player.y < highestY then
        highestY = player.y
    end

    -- Collect coins
    for _, c in ipairs(coins) do
        if not c.collected then
            local dx = player.x + 18 - c.x
            local dy = player.y + 20 - c.y

            if dx * dx + dy * dy < 28 * 28 then
                c.collected = true
                coinCount = coinCount + 1
            end
        end
    end

    -- Score
    score = math.max(
        0,
        math.floor((480 - highestY) / 10)
    ) + coinCount * 50

    -- Generate more platforms
    local highestPlatform = 100000
    local previousX = 320

    for _, p in ipairs(platforms) do
        if p.y < highestPlatform then
            highestPlatform = p.y
            previousX = p.x
        end
    end

    while highestPlatform > cameraY - 700 do
        highestPlatform = highestPlatform - random(75, 95)

        local x = previousX + random(-160, 160)
        x = math.max(20, math.min(W - 150, x))

        createPlatform(x, highestPlatform)

        previousX = x
    end

    -- Remove old platforms
    for i = #platforms, 1, -1 do
        if platforms[i].y > cameraY + H + 100 then
            table.remove(platforms, i)
        end
    end

    -- Remove collected coins
    for i = #coins, 1, -1 do
        if coins[i].collected or
           coins[i].y > cameraY + H + 100 then
            table.remove(coins, i)
        end
    end

    -- Game over
    if player.y - cameraY > H + 60 then
        gameOver = true
    end
end

-- Draw everything
function love.draw()
    -- Sky background
    love.graphics.setColor(0.40, 0.76, 1)
    love.graphics.rectangle("fill", 0, 0, W, H)

    -- Sun
    love.graphics.setColor(1, 0.88, 0.35)
    love.graphics.circle("fill", 700, 90, 48)

    -- Sun decoration
    love.graphics.setColor(1, 0.95, 0.65)
    love.graphics.circle("line", 700, 90, 57)

    -- Clouds
    for _, c in ipairs(clouds) do
        local y = (c.y - cameraY * 0.2) % 750
        drawCloud(c.x, y, c.size)
    end

    -- Platforms
    for _, p in ipairs(platforms) do
        drawPlatform(p)
    end

    -- Coins
    for _, c in ipairs(coins) do
        if not c.collected then
            local y = c.y - cameraY

            love.graphics.setColor(1, 0.72, 0.05)
            love.graphics.circle("fill", c.x, y, 13)

            love.graphics.setColor(1, 0.95, 0.5)
            love.graphics.circle("line", c.x, y, 9)
        end
    end

    -- Player
    drawPlayer()

    -- Score panel
    love.graphics.setColor(0.08, 0.22, 0.42, 0.85)
    love.graphics.rectangle(
        "fill", 15, 15, 205, 95, 14, 14
    )

    love.graphics.setColor(1, 1, 1)
    love.graphics.print("SKY JUMPER", 30, 26)

    love.graphics.print("SCORE: " .. score, 30, 55)
    love.graphics.print("COINS: " .. coinCount, 30, 80)

    -- Controls
    love.graphics.setColor(1, 1, 1, 0.8)
    love.graphics.printf(
        "A / D or LEFT / RIGHT to move",
        0, 565, W, "center"
    )

    -- Game over screen
    if gameOver then
        love.graphics.setColor(0, 0, 0, 0.65)
        love.graphics.rectangle("fill", 0, 0, W, H)

        love.graphics.setColor(1, 1, 1)

        love.graphics.printf(
            "GAME OVER!",
            0, 210, W, "center"
        )

        love.graphics.printf(
            "Your Score: " .. score,
            0, 270, W, "center"
        )

        love.graphics.printf(
            "Coins Collected: " .. coinCount,
            0, 310, W, "center"
        )

        love.graphics.setColor(1, 0.85, 0.3)
        love.graphics.printf(
            "PRESS R TO PLAY AGAIN",
            0, 380, W, "center"
        )
    end
end

-- Keyboard controls
function love.keypressed(key)
    if gameOver and key == "r" then
        resetGame()
    end

    if key == "escape" then
        love.event.quit()
    end
end
