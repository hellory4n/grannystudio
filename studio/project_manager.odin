package studio

import clay "../thirdparty/clay/bindings/odin/clay-odin"

project_manager :: proc()
{
	if clay.UI(clay.ID("project manager"))(
	{
		backgroundColor = BLACK_100,
		layout = {sizing = LAYOUT_EXPAND(), childAlignment = CENTER_ALIGN()},
	},
	) {
		if clay.UI(clay.ID("open asset directory"))(
		{
			backgroundColor = BLACK_200,
			cornerRadius = CORNER_RADIUS,
			layout = {
				padding = {16, 16, 16, 16},
				sizing = {
					width = clay.SizingPercent(0.5),
					height = clay.SizingPercent(0.3),
				},
				layoutDirection = .TopToBottom,
				childGap = 8,
				childAlignment = {x = .Left, y = .Center},
			},
		},
		) {
			clay.Text("Granny Studio", HEADER_TEXT())
			clay.Text(
				"Please select an 'assets' directory. You can get one by extracting an APK of the game as a ZIP archive.",
				NORMAL_TEXT(),
			)
			primary_button("Open...")
		}
	}
}
