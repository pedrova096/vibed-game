local game = {
  background = {0.08, 0.1, 0.16},
  clickCount = 0,
  object = {
    x = 270,
    y = 540,
    radius = 70,
    pulse = 0,
    baseColor = {0.23, 0.75, 0.95},
    hitColor = {1.0, 0.45, 0.25},
    flash = 0
  }
}

local function pointInCircle(px, py, cx, cy, r)
  local dx = px - cx
  local dy = py - cy
  return (dx * dx + dy * dy) <= (r * r)
end

function love.load()
  love.graphics.setBackgroundColor(game.background)
  love.graphics.setLineStyle("smooth")
end

function love.update(dt)
  game.object.pulse = game.object.pulse + dt * 2.2
  game.object.flash = math.max(0, game.object.flash - dt * 2.5)
end

function love.draw()
  local cx = game.object.x
  local cy = game.object.y
  local baseRadius = game.object.radius
  local pulseRadius = baseRadius + math.sin(game.object.pulse) * 6

  love.graphics.setColor(1, 1, 1, 0.12)
  love.graphics.circle("line", cx, cy, pulseRadius + 16)

  local colorA = game.object.baseColor
  local colorB = game.object.hitColor
  local t = game.object.flash
  local r = colorA[1] * (1 - t) + colorB[1] * t
  local g = colorA[2] * (1 - t) + colorB[2] * t
  local b = colorA[3] * (1 - t) + colorB[3] * t

  love.graphics.setColor(r, g, b, 1)
  love.graphics.circle("fill", cx, cy, pulseRadius)

  love.graphics.setColor(1, 1, 1, 0.7)
  love.graphics.setLineWidth(3)
  love.graphics.circle("line", cx, cy, pulseRadius)

  love.graphics.setColor(1, 1, 1, 1)
  love.graphics.printf("VibedGame", 0, 90, 540, "center")
  love.graphics.printf("Portrait mode demo", 0, 130, 540, "center")
  love.graphics.printf("Tap the orb", 0, 210, 540, "center")
  love.graphics.printf("Clicks: " .. tostring(game.clickCount), 0, 770, 540, "center")
end

function love.mousepressed(x, y, button)
  if button ~= 1 then
    return
  end

  if pointInCircle(x, y, game.object.x, game.object.y, game.object.radius + 10) then
    game.clickCount = game.clickCount + 1
    game.object.flash = 1
  end
end

function love.touchpressed(_, x, y)
  local width = love.graphics.getWidth()
  local height = love.graphics.getHeight()
  local px = x * width
  local py = y * height

  if pointInCircle(px, py, game.object.x, game.object.y, game.object.radius + 10) then
    game.clickCount = game.clickCount + 1
    game.object.flash = 1
  end
end
