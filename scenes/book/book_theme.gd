class_name BookTheme
extends Resource

## Declares both the visual skin and which page-layout scene to use, so a
## story can swap its entire book appearance (including page structure,
## not just colors/textures) by pointing at a different BookTheme resource.
## A given layout_scene defines which of the fields below it actually uses.

@export var layout_scene: PackedScene

@export_group("Skin")
@export var background: Texture2D
@export var font_regular: Font
@export var font_bold: Font
@export var text_color: Color = Color(0.15, 0.1, 0.05)
@export var choice_button_style: StyleBox
