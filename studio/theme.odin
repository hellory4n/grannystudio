package studio

import clay "../thirdparty/clay/bindings/odin/clay-odin"
import rl "vendor:raylib"

BLACK_100 := clay.Color{0x05, 0x08, 0x0d, 0xff}
BLACK_200 := clay.Color{0x0e, 0x14, 0x1f, 0xff}
BLACK_300 := clay.Color{0x27, 0x34, 0x45, 0xff}
BLACK_400 := clay.Color{0x48, 0x5a, 0x6c, 0xff}
BLACK_500 := clay.Color{0x66, 0x78, 0x85, 0xff}

WHITE_100 := clay.Color{0x55, 0x57, 0x61, 0xff}
WHITE_200 := clay.Color{0x7e, 0x80, 0x87, 0xff}
WHITE_300 := clay.Color{0xab, 0xac, 0xae, 0xff}
WHITE_400 := clay.Color{0xd4, 0xd4, 0xd4, 0xff}
WHITE_500 := clay.Color{0xfa, 0xfa, 0xfa, 0xff}

YELLOW_100 := clay.Color{0xad, 0x5f, 0x00, 0xff}
YELLOW_200 := clay.Color{0xd4, 0x8e, 0x15, 0xff}
YELLOW_300 := clay.Color{0xf9, 0xc4, 0x40, 0xff}
YELLOW_400 := clay.Color{0xff, 0xe1, 0x6b, 0xff}
YELLOW_500 := clay.Color{0xff, 0xf3, 0x94, 0xff}

GREEN_100 := clay.Color{0x20, 0x6b, 0x00, 0xff}
GREEN_200 := clay.Color{0x3a, 0x91, 0x04, 0xff}
GREEN_300 := clay.Color{0x68, 0xb7, 0x23, 0xff}
GREEN_400 := clay.Color{0x9b, 0xdb, 0x4d, 0xff}
GREEN_500 := clay.Color{0xd1, 0xff, 0x82, 0xff}

REGULAR_FONT: u16 = 0
REGULAR_FONT_PATH: cstring = "assets/Figtree-Regular.ttf"

BOLD_FONT: u16 = 1
BOLD_FONT_PATH: cstring = "assets/Figtree-Bold.ttf"

CORNER_RADIUS :: clay.CornerRadius {
	topLeft     = 8,
	topRight    = 8,
	bottomLeft  = 8,
	bottomRight = 8,
}

LAYOUT_EXPAND :: #force_inline proc() -> clay.Sizing
{
	return {width = clay.SizingGrow(), height = clay.SizingGrow()}
}

LAYOUT_HORIZONTAL_EXPAND :: #force_inline proc() -> clay.Sizing
{
	return {width = clay.SizingGrow()}
}

LAYOUT_VERTICAL_EXPAND :: #force_inline proc() -> clay.Sizing
{
	return {height = clay.SizingGrow()}
}

CENTER_ALIGN :: #force_inline proc() -> clay.ChildAlignment
{
	return {x = .Center, y = .Center}
}

HEADER_TEXT :: #force_inline proc() -> clay.TextElementConfig
{
	return clay.TextElementConfig{textColor = WHITE_500, fontId = BOLD_FONT, fontSize = 24}
}

REGULAR_TEXT :: #force_inline proc() -> clay.TextElementConfig
{
	return clay.TextElementConfig{textColor = WHITE_500, fontId = REGULAR_FONT, fontSize = 20}
}

BOLD_TEXT :: #force_inline proc() -> clay.TextElementConfig
{
	return clay.TextElementConfig{textColor = WHITE_500, fontId = BOLD_FONT, fontSize = 20}
}

BORDER_WIDTH::#force_inline proc()->clay.BorderWidth{
	return {left = 2, right = 2, top = 2, bottom = 2}
}

primary_button :: #force_inline proc($text: string) -> bool
{
	is_hovered: bool
	if clay.UI()(
	{
		backgroundColor = GREEN_300 if clay.Hovered() else GREEN_200,
		cornerRadius = CORNER_RADIUS,
		layout = {
			padding = {32, 32, 16, 16},
			sizing = {width = clay.SizingGrow(), height = clay.SizingFixed(32)},
			childAlignment = CENTER_ALIGN(),
		},
		border = {color = GREEN_100, width = BORDER_WIDTH()},
	},
	) {
		is_hovered = clay.Hovered()
		clay.Text(text, BOLD_TEXT())
	}

	return is_hovered && rl.IsMouseButtonPressed(.LEFT)
}

secondary_button :: #force_inline proc($text: string) -> bool
{
	is_hovered: bool
	if clay.UI()(
	{
		backgroundColor = BLACK_300 if clay.Hovered() else BLACK_200,
		cornerRadius = CORNER_RADIUS,
		layout = {
			padding = {32, 32, 16, 16},
			sizing = {width = clay.SizingGrow(), height = clay.SizingFixed(32)},
			childAlignment = CENTER_ALIGN(),
		},
		border = {color = BLACK_100, width = BORDER_WIDTH() },
	},
	) {
		is_hovered = clay.Hovered()
		clay.Text(text, REGULAR_TEXT())
	}

	return is_hovered && rl.IsMouseButtonPressed(.LEFT)
}

// man
message_box :: proc(text: string)
{
	global.in_dialog = true
	global.message_box_text = text
}
