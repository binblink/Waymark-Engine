class_name ContinueArrowButton
extends BaseButton

## Ornamental "advance the story" control shown instead of a choice button
## when a scene has no choices. Drawn procedurally (parchment medallion +
## border + arrow glyph) so it matches the book's engraved style without a
## bespoke texture asset, and so it can pick up whatever a BookTheme's
## choice_button_style colors are via apply_theme_colors().

var background_color := Color(0.93, 0.87, 0.76, 1)
var border_color := Color(0.62, 0.47, 0.2, 1)
var glyph_color := Color(0.15, 0.1, 0.05, 1)


func _ready() -> void:
	mouse_entered.connect(queue_redraw)
	mouse_exited.connect(queue_redraw)
	button_down.connect(queue_redraw)
	button_up.connect(queue_redraw)
	resized.connect(queue_redraw)


func apply_theme_colors(background: Color, border: Color, glyph: Color) -> void:
	background_color = background
	border_color = border
	glyph_color = glyph
	queue_redraw()


func _draw() -> void:
	var center := size * 0.5
	var scale_factor: float = 1.0
	match get_draw_mode():
		BaseButton.DRAW_HOVER:
			scale_factor = 1.08
		BaseButton.DRAW_PRESSED, BaseButton.DRAW_HOVER_PRESSED:
			scale_factor = 0.95
	var radius: float = minf(size.x, size.y) * 0.5 * scale_factor
	var border_width: float = maxf(2.0, radius * 0.1)

	draw_circle(center, radius, background_color)
	draw_arc(center, radius - border_width * 0.5, 0.0, TAU, 32, border_color, border_width, true)
	_draw_arrow_glyph(center, radius * 0.5)


func _draw_arrow_glyph(center: Vector2, glyph_radius: float) -> void:
	var points := PackedVector2Array([
		center + Vector2(-glyph_radius * 0.5, -glyph_radius),
		center + Vector2(glyph_radius * 0.8, 0.0),
		center + Vector2(-glyph_radius * 0.5, glyph_radius),
	])
	draw_colored_polygon(points, glyph_color)
