package studio

import "core:fmt"
import "core:os"
import "core:strings"

global: struct {
	project_loaded:   bool,
	in_dialog:        bool,
	message_box_text: string,
}

load_project :: proc(path: string)
{
	subpath :: proc(path, sub: string) -> string
	{
		return strings.join({path, sub}, sep = "/", allocator = context.temp_allocator)
	}

	if !os.exists(subpath(path, "game.xml.mp3")) {
		message_box("Directory doesn't seem to be a Granny Smith assets folder. (should have a 'game.xml.mp3' file)")
		return
	}

	global.project_loaded = true
}
