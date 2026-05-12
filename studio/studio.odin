package studio

import clay "../thirdparty/clay/bindings/odin/clay-odin"

studio_init :: proc()
{
	// TODO
}

studio_free :: proc()
{
	// TODO
}

studio_ui :: proc()
{
	if clay.UI()(
	{
		backgroundColor = {255, 0, 0, 255},
		layout = {sizing = {width = clay.SizingGrow(), height = clay.SizingGrow()}},
	},
	) {  }
}
