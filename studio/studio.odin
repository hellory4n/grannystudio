package studio

import clay "../thirdparty/clay/bindings/odin/clay-odin"
import rl "vendor:raylib"

studio_init :: proc()
{
	assign_at(
		&raylib_fonts,
		REGULAR_FONT,
		Raylib_Font {
			fontId = REGULAR_FONT,
			font = rl.LoadFontEx(
				REGULAR_FONT_PATH,
				fontSize = 48,
				codepoints = nil,
				codepointCount = 400,
			),
		},
	)
	rl.SetTextureFilter(raylib_fonts[0].font.texture, .BILINEAR)

	assign_at(
		&raylib_fonts,
		BOLD_FONT,
		Raylib_Font {
			fontId = BOLD_FONT,
			font = rl.LoadFontEx(
				BOLD_FONT_PATH,
				fontSize = 48,
				codepoints = nil,
				codepointCount = 400,
			),
		},
	)
	rl.SetTextureFilter(raylib_fonts[1].font.texture, .BILINEAR)
}

studio_free :: proc()
{
	for font in raylib_fonts{
		rl.UnloadFont(font.font)
	}
}

studio_ui :: proc()
{
	if !project.loaded {
		project_manager()
		return
	}
}
