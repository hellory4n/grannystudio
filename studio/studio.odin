package studio

import clay "../thirdparty/clay/bindings/odin/clay-odin"
import nfd "../thirdparty/nativefiledialog"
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

	nfd.Init()
}

studio_free :: proc()
{
	defer nfd.Quit()

	for font in raylib_fonts {
		rl.UnloadFont(font.font)
	}
}

studio_ui :: proc()
{
	if !global.project_loaded {
		project_manager()
	} else {
		// TODO
	}

	// linking with MessageBox conflicts with raylib
	// so have a horrible message box implementation
	if global.in_dialog {
		if clay.UI()(
		{
			backgroundColor = {0, 0, 0, 127},
			layout = {sizing = LAYOUT_EXPAND(), childAlignment = CENTER_ALIGN()},
			floating = {
				zIndex = 1000,
				attachTo = .Root,
				attachment = {parent = .CenterCenter, element = .CenterCenter},
			},
		},
		) {
			if clay.UI(clay.ID("dialog"))(
			{
				backgroundColor = BLACK_200,
				cornerRadius = CORNER_RADIUS,
				layout = {
					padding = {64, 64, 16, 16},
					sizing = {
						width = clay.SizingPercent(0.6),
						height = clay.SizingPercent(0.3),
					},
					layoutDirection = .TopToBottom,
					childGap = 8,
					childAlignment = {x = .Left, y = .Center},
				},
				border = {color = BLACK_100, width = BORDER_WIDTH()},
			},
			) {
				clay.Text(global.message_box_text, REGULAR_TEXT())
				if secondary_button("OK") {
					global.in_dialog = false
				}
			}
		}
	}
}
