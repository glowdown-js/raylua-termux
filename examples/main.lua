local raylib = require("raylib")

raylib.InitWindow(800, 450, "FFI works!")
raylib.SetTargetFPS(60)

while not raylib.WindowShouldClose() do
  raylib.BeginDrawing()
  raylib.ClearBackground(raylib.RAYWHITE)
  raylib.DrawText("every func!", 190, 200, 20, raylib.LIGHTGRAY)
  raylib.DrawRectangle(100, 100, 50, 50, raylib.RED)
  raylib.EndDrawing()
end

raylib.CloseWindow()
