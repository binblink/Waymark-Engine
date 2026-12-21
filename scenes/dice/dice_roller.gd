class_name DiceRoller
extends Control

## Embeddable d20 roll widget — 2D "digital roller" style. No physics: the
## number flips rapidly through random values, easing to a stop on a true
## random result. Public API is unchanged from the earlier 3D version, so
## nothing downstream needs to change: call roll(), listen for
## dice_rolled(result).

signal roll_started()
signal dice_rolled(result: int)

@export var min_value: int = 1
@export var max_value: int = 20
@export var spin_duration: float = 1.0
@export var spin_step_start: float = 0.05
@export var spin_step_end: float = 0.18

@onready var _value_label: Label = $Panel/ValueLabel
@onready var _spin_timer: Timer = $SpinTimer

var _rolling := false
var _last_result := 0
var _elapsed := 0.0
var _final_result := 0
var _launch := Button.new()


func _ready() -> void:
	_spin_timer.one_shot = true
	_spin_timer.timeout.connect(_on_spin_tick)
	_value_label.pivot_offset = _value_label.size / 2.0
	add_child(_launch)
	_launch.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_launch.text = "Lancer le dé"
	_launch.hide()
	_launch.pressed.connect(roll)


func prompt() -> void:
	_launch.show()
	_launch.grab_focus()


func roll() -> void:
	if _rolling:
		return
	_launch.hide()
	_rolling = true
	_elapsed = 0.0
	_final_result = randi_range(min_value, max_value)
	roll_started.emit()
	_on_spin_tick()


func is_rolling() -> bool:
	return _rolling


func get_last_result() -> int:
	return _last_result


func _on_spin_tick() -> void:
	if _elapsed >= spin_duration:
		_finish_roll()
		return

	_value_label.text = str(randi_range(min_value, max_value))

	var t := _elapsed / spin_duration
	var step: float = lerp(spin_step_start, spin_step_end, t)
	_elapsed += step
	_spin_timer.start(step)


func _finish_roll() -> void:
	_spin_timer.stop()
	_rolling = false
	_last_result = _final_result
	_value_label.text = str(_final_result)
	_play_landing_bounce()
	dice_rolled.emit(_final_result)


func _play_landing_bounce() -> void:
	_value_label.pivot_offset = _value_label.size / 2.0
	_value_label.scale = Vector2(1.35, 1.35)
	var tween := create_tween()
	tween.tween_property(_value_label, "scale", Vector2.ONE, 0.35) \
		.set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
