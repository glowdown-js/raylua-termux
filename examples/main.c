#include "raylib.h"

int main(void) {
  InitWindow(800, 450, "C + raylib");
  SetTargetFPS(60);
  while (!WindowShouldClose()) {
    BeginDrawing();
    ClearBackground(RAYWHITE);
    DrawText("C works!", 190, 200, 20, LIGHTGRAY);
    EndDrawing();
  }
  CloseWindow();
  return 0;
}
