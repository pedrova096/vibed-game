function love.conf(t)
  t.identity = "VibedGame"
  t.console = false

  t.window.title = "VibedGame"
  t.window.width = 540
  t.window.height = 960
  t.window.resizable = false
  t.window.vsync = 1
  t.window.msaa = 2

  t.modules.physics = false
end
