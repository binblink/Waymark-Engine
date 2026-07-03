class_name ScratchMark
extends Control

## Damage-taken flash overlay. Draws jagged red claw marks procedurally by
## default (4 parallel tapering slashes, torn-edge jitter) — or shows a
## story-supplied texture instead when a combat's JSON "damage_effect"
## field points at one. Either way, CombatPanel just toggles this node's
## visibility/modulate; it doesn't care which mode is active.

@onready var _texture_rect: TextureRect = $TextureRect

var custom_texture: Texture2D:
	set(value):
		custom_texture = value
		if is_inside_tree():
			_apply_mode()


func _ready() -> void:
	_apply_mode()


func _apply_mode() -> void:
	_texture_rect.texture = custom_texture
	_texture_rect.visible = custom_texture != null
	queue_redraw()


func _draw() -> void:
	if custom_texture:
		return
	_draw_claw_marks()


func _draw_claw_marks() -> void:
	var claw_lengths := [1.0, 0.86, 0.7, 0.52]
	var spacing: float = size.x / (claw_lengths.size() + 1.0)
	for i in claw_lengths.size():
		var top := Vector2(spacing * (i + 1) - size.x * 0.18, size.y * 0.02)
		_draw_claw(top, size.y * 0.9 * claw_lengths[i])


func _draw_claw(top: Vector2, length: float) -> void:
	var angle := deg_to_rad(18.0)
	var dir := Vector2(sin(angle), cos(angle))
	var perp := Vector2(-dir.y, dir.x)
	var half_widths := [3.0, 5.5, 6.5, 6.0, 5.0, 3.5, 1.5]
	var jitter := [0.6, -0.8, 0.5, -0.5, 0.7, -0.6, 0.0]
	var steps := half_widths.size() - 1

	var left := PackedVector2Array()
	var right := PackedVector2Array()
	for s in half_widths.size():
		var t: float = float(s) / steps
		var p := top + dir * (length * t)
		var w: float = half_widths[s] + jitter[s]
		left.append(p - perp * w)
		right.append(p + perp * w)

	var points := PackedVector2Array()
	points.append_array(left)
	for i in range(right.size() - 1, -1, -1):
		points.append(right[i])

	draw_colored_polygon(points, Color(0.72, 0.04, 0.03, 0.92))
	for i in points.size():
		draw_line(points[i], points[(i + 1) % points.size()], Color(0.32, 0.02, 0.02, 0.9), 1.2)
