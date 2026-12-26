extends PanelContainer

signal choice_selected(index: int)
var column := VBoxContainer.new()
var heading := Label.new()
var body := RichTextLabel.new()
var choices := VBoxContainer.new()
var typing: Tween
var animate := true
var duration := 0.94
var ink := Color("78ffba")

func _ready() -> void:
	var screen := StyleBoxFlat.new()
	screen.bg_color = Color("061713")
	screen.set_content_margin_all(42)
	screen.border_color = Color("214539")
	screen.set_border_width_all(10)
	screen.set_corner_radius_all(26)
	add_theme_stylebox_override("panel",screen)
	var mono := SystemFont.new()
	mono.font_names = PackedStringArray(["Consolas","Courier New","Monospace"])
	theme = Theme.new()
	theme.default_font = mono
	theme.default_font_size = 21
	add_child(column)
	column.add_theme_constant_override("separation",18)
	column.add_child(heading)
	column.add_child(HSeparator.new())
	body.size_flags_vertical = SIZE_EXPAND_FILL
	body.bbcode_enabled = true
	column.add_child(body)
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size.y = 140
	scroll.follow_focus = true
	column.add_child(scroll)
	choices.size_flags_horizontal = SIZE_EXPAND_FILL
	scroll.add_child(choices)


func apply_theme(_skin: BookTheme) -> void:
	configure({})


func configure(options: Dictionary) -> void:
	var panel := get_theme_stylebox("panel") as StyleBoxFlat
	panel.bg_color = Color.from_string(options.get("screen_color","061713"),panel.bg_color)
	panel.border_color = Color.from_string(options.get("frame_color","214539"),panel.border_color)
	ink = Color.from_string(options.get("terminal_color","78ffba"),ink)
	heading.modulate = ink
	body.modulate = ink
	body.add_theme_font_size_override("normal_font_size",int(options.get("font_size",24)))
	animate = options.get("animate",true)
	duration = options.get("duration",0.94)


func set_headings(chapter: String, title: String, _caption: String) -> void:
	heading.text = "SYS  //  " + chapter.to_upper() + "  >  " + title.to_upper()


func set_page(text: String, labels: Array[String], _art = null, _actor = null) -> void:
	if typing:
		typing.kill()
	body.text = text
	body.scroll_to_line(0)
	body.visible_ratio = 1.0
	if animate:
		typing = create_tween()
		typing.tween_property(body,"visible_ratio",1.0,duration).from(0.0)
	for child in choices.get_children():
		choices.remove_child(child)
		child.queue_free()
	for i in maxi(1,labels.size()):
		var button := Button.new()
		button.text = "> %02d   %s" % [i+1,labels[i] if labels.size() else "Continuer"]
		button.flat = true
		button.alignment = HORIZONTAL_ALIGNMENT_LEFT
		button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		button.add_theme_color_override("font_color",ink)
		button.pressed.connect(choice_selected.emit.bind(i))
		choices.add_child(button)
