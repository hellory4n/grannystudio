package studio

import clay "../thirdparty/clay/bindings/odin/clay-odin"
import nfd "../thirdparty/nativefiledialog"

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
				padding = {64, 64, 16, 16},
				sizing = {
					width = clay.SizingPercent(0.8),
					height = clay.SizingPercent(0.6),
				},
				layoutDirection = .TopToBottom,
				childGap = 12,
				childAlignment = {x = .Left, y = .Center},
			},
			border = {color = BLACK_300, width = BORDER_WIDTH()},
		},
		) {
			clay.Text("Granny Studio", HEADER_TEXT())
			clay.Text(
				"Please select an 'assets' directory. You can get one by extracting an APK of the game as a ZIP archive.",
				REGULAR_TEXT(),
			)

			clay.UI()(
			{
				layout = {
					sizing=LAYOUT_HORIZONTAL_EXPAND(),
					layoutDirection = .LeftToRight,
					childGap = 12,
				},
			},
			)
			if primary_button("Open...") {
				open_project_dialog()
			}
			if secondary_button("Open latest") {
				message_box("TODO lol")
			}
		}
	}
}

open_project_dialog :: proc()
{
	path: cstring
	args := nfd.Pick_Folder_Args{}

	res := nfd.PickFolderU8_With(&path, &args)
	switch res {
	case .Okay:
		load_project(string(path))
	case .Cancel:
		return
	case .Error:
		// TODO
		return
	}
}
