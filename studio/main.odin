package studio

import clay "../thirdparty/clay/bindings/odin/clay-odin"
import "core:c"
import rl "vendor:raylib"

main :: proc()
{
	// setup raylib
	rl.SetConfigFlags({.WINDOW_RESIZABLE})
	rl.InitWindow(width = 800, height = 600, title = "Granny Studio")
	rl.SetExitKey(.KEY_NULL)
	defer rl.CloseWindow()

	// setup clay
	clay_required_mem := clay.MinMemorySize()
	clay_memory := make([]u8, clay_required_mem)
	defer delete(clay_memory)

	clay_arena := clay.CreateArenaWithCapacityAndMemory(
		c.size_t(clay_required_mem),
		raw_data(clay_memory),
	)
	clay.Initialize(
		clay_arena,
		{width = f32(rl.GetScreenWidth()), height = f32(rl.GetScreenHeight())},
		{handler = clay_raylib_error_handler},
	)
	clay.SetMeasureTextFunction(measure_text, nil)

	studio_init()
	defer studio_free()

	for !rl.WindowShouldClose() {
		defer free_all(context.temp_allocator)

		mouse := rl.GetMousePosition()
		scroll := rl.GetMouseWheelMoveV()
		clay.SetPointerState({mouse.x, mouse.y}, rl.IsMouseButtonDown(.LEFT))
		clay.UpdateScrollContainers(
			enableDragScrolling = true,
			scrollDelta = {scroll.x, scroll.y},
			deltaTime = rl.GetFrameTime(),
		)
		clay.SetLayoutDimensions(
			{width = f32(rl.GetScreenWidth()), height = f32(rl.GetScreenHeight())},
		)

		clay.BeginLayout()
		studio_ui()
		render_commands := clay.EndLayout(deltaTime = rl.GetFrameTime())

		rl.BeginDrawing()
		rl.ClearBackground(rl.BLACK)
		clay_raylib_render(&render_commands)
		rl.EndDrawing()
	}
}
