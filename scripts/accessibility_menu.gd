extends CanvasLayer
## Accessibility menu. Esc or the Settings button opens it, and it lists the controls.

signal reduce_motion_changed(enabled: bool)

const TEXT_COLOR := Color("192B32")
const HOVER_COLOR := Color("#E8C782")
const MOVE_ACTIONS := ["move_up", "move_left", "move_down", "move_right"]  # shown together in one row, like W A S D
const ACTIONS := {  # action name from the Input Map, then the name players see
	"interact": "Fish / continue",
	"action": "Attack",
	"dodge": "Dodge",
	"toggle_minimap": "Toggle minimap",
}
const CONTROLLER_LABELS := {
	"interact": "A",
	"action": "RB",
	"dodge": "B",
	"toggle_minimap": "Y",
}
var reduce_motion := false  # other scripts check this before they shake the screen

var pause_rows: VBoxContainer
var sound_rows: VBoxContainer
var pause_heading: Label
var resume_button: Button
var title_button: Button
var previous_focus: Control
var sound_button: Button
var main_volume_slider: HSlider
@onready var panel: PanelContainer = $PanelContainer
@onready var rows: VBoxContainer = $PanelContainer/VBoxContainer


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS  # keeps working while the game is paused
	layer = 20  # draws on top of the HUD and the fight result card
	var dim := ColorRect.new()  # darkens the screen behind the menu and blocks clicks to it
	dim.color = Color(0, 0, 0, 0.5)
	dim.size = Vector2(320, 180)
	add_child(dim)
	move_child(dim, 0)  # moves it behind the panel
	panel.add_theme_stylebox_override("panel", _box_style(Color("#F4E5C2"), 2, 8))
	rows.add_theme_constant_override("separation", 3)
	rows.add_child(_make_label("Accessibility", 10))
	var move_row := _make_row("Move (Stick / D-pad)")
	for action in MOVE_ACTIONS:  # one small key for each direction
		var key := _make_key_button(action)
		key.custom_minimum_size = Vector2(16, 0)
		move_row.add_child(key)
	rows.add_child(move_row)
	for action in ACTIONS:  # one row for each of the other actions
		var row := _make_row(ACTIONS[action])
		row.add_child(_make_key_button(action))
		rows.add_child(row)
	var motion_row := _make_row("Reduce motion")
	var motion_button := _make_button("Off")
	motion_button.toggle_mode = true  # stays pressed in after you click it, until you click it again
	motion_button.toggled.connect(_on_reduce_motion_toggled.bind(motion_button))
	motion_row.add_child(motion_button)
	rows.add_child(motion_row)
	var accessibility_back_button := _make_button("Back")
	accessibility_back_button.pressed.connect(_back_from_accessibility)
	rows.add_child(accessibility_back_button)
	panel.size = Vector2(176, 0)  # fixed width, and the height grows to fit the rows
	panel.position = (Vector2(320, 180) - panel.size) / 2  # center it on the screen
	pause_rows = VBoxContainer.new()
	pause_rows.add_theme_constant_override("separation", 3)
	panel.add_child(pause_rows)

	pause_heading = _make_label("Paused", 10)
	pause_rows.add_child(pause_heading)

	resume_button = _make_button("Resume")
	resume_button.pressed.connect(close)
	pause_rows.add_child(resume_button)

	var accessibility_button := _make_button("Accessibility")
	accessibility_button.pressed.connect(open)
	pause_rows.add_child(accessibility_button)
	sound_button = _make_button("Sound Settings")
	sound_button.pressed.connect(_open_sound_settings)
	pause_rows.add_child(sound_button)

	title_button = _make_button("Return to Title")
	title_button.pressed.connect(_return_to_title)
	pause_rows.add_child(title_button)

	sound_rows = VBoxContainer.new()
	sound_rows.add_theme_constant_override("separation", 3)
	panel.add_child(sound_rows)
	sound_rows.add_child(_make_label("Sound Settings", 10))
	main_volume_slider = _add_volume_row("Main Volume", "Master")
	_add_volume_row("Music Volume", "Music")

	var back_button := _make_button("Back")
	back_button.pressed.connect(_back_from_sound_settings)
	sound_rows.add_child(back_button)
	sound_rows.hide()
	pause_rows.hide()
	hide()


func _box_style(bg_color: Color, border: int, margin: int) -> StyleBoxFlat:  # a box with a dark border
	var style := StyleBoxFlat.new()
	style.bg_color = bg_color
	style.border_color = TEXT_COLOR
	style.set_border_width_all(border)
	style.set_corner_radius_all(3)
	style.set_content_margin_all(margin)
	return style


func _make_label(text: String, font_size: int) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_color_override("font_color", TEXT_COLOR)
	label.add_theme_font_size_override("font_size", font_size)
	return label


func _make_row(text: String) -> HBoxContainer:  # a row with a name on the left and room for keys on the right
	var row := HBoxContainer.new()
	var name_label := _make_label(text, 8)
	name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL  # pushes the keys to the right side
	row.add_child(name_label)
	return row


func _make_button(text: String) -> Button:  # a white button with a dark border
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(48, 0)
	button.add_theme_font_size_override("font_size", 8)
	button.add_theme_stylebox_override("normal", _box_style(Color("#FFF5DF"), 1, 2))
	button.add_theme_stylebox_override("hover", _box_style(HOVER_COLOR, 1, 2))
	button.add_theme_stylebox_override("pressed", _box_style(HOVER_COLOR, 1, 2))
	for color_name in ["font_color", "font_hover_color", "font_pressed_color", "font_hover_pressed_color", "font_focus_color"]:
		button.add_theme_color_override(color_name, TEXT_COLOR)  # dark text in every state, for contrast
	return button


func _make_key_button(action: String) -> Button:
	var keyboard_text := _key_name(action)
	var controller_text: String = CONTROLLER_LABELS.get(action, "")
	var button_text := keyboard_text

	if not controller_text.is_empty():
		button_text += "  |  " + controller_text

	var key := _make_button(button_text)
	key.focus_mode = Control.FOCUS_NONE
	return key


func _key_name(action: String) -> String:  # the first key set for an action, like "W"
	for event in InputMap.action_get_events(action):
		if event is InputEventKey:
			return event.as_text_physical_keycode()
	return "None"


func _on_reduce_motion_toggled(is_on: bool, button: Button) -> void:
	reduce_motion = is_on
	button.text = "On" if is_on else "Off"
	reduce_motion_changed.emit(is_on)


func open() -> void:
	sound_rows.hide()
	pause_rows.hide()
	rows.show()
	_show_menu()

func open_settings() -> void:
	_open_pause_menu()

func _open_pause_menu() -> void:
	var scene := get_tree().current_scene
	var on_title := scene != null and scene.scene_file_path == "res://scenes/ui/title_screen.tscn"

	pause_heading.text = "Settings" if on_title else "Paused"
	resume_button.text = "Back" if on_title else "Resume"
	title_button.visible = not on_title

	sound_rows.hide()
	rows.hide()
	pause_rows.show()
	_show_menu()
	resume_button.grab_focus()


func _show_menu() -> void:
	if not visible:
		previous_focus = get_viewport().gui_get_focus_owner()
	panel.size = Vector2(176, 0)
	panel.position = ((Vector2(320, 180) - panel.size) / 2).round()
	show()
	get_tree().paused = true
	
func close() -> void:
	hide()
	get_tree().paused = false
	if is_instance_valid(previous_focus) and previous_focus.is_visible_in_tree():
		previous_focus.grab_focus()
	previous_focus = null
	
func _input(event: InputEvent) -> void:
	var controller_back: bool = (
		event is InputEventJoypadButton
		and event.button_index == JOY_BUTTON_B
		and event.pressed
	)
	if not event.is_action_pressed("ui_cancel") and not (visible and controller_back):
		return

	if get_tree().current_scene == null:
		return

	if visible:
		if sound_rows.visible:
			_back_from_sound_settings()
		elif rows.visible:
			_open_pause_menu()
		else:
			close()
	elif not get_tree().paused:
		_open_pause_menu()
	else:
		return

	get_viewport().set_input_as_handled()
	
func _open_sound_settings() -> void:
	rows.hide()
	pause_rows.hide()
	sound_rows.show()
	_show_menu()
	main_volume_slider.grab_focus()
	
func _back_from_sound_settings() -> void:
	_open_pause_menu()
	sound_button.grab_focus()


func _add_volume_row(label_text: String, bus_name: String) -> HSlider:
	var row := _make_row(label_text)
	var bus_index := AudioServer.get_bus_index(bus_name)
	var slider := HSlider.new()
	slider.focus_mode = Control.FOCUS_ALL
	slider.custom_minimum_size.x = 72
	slider.max_value = 100
	slider.step = 1
	slider.value = AudioServer.get_bus_volume_linear(bus_index) * 100.0
	slider.value_changed.connect(func(percent: float) -> void:
		AudioServer.set_bus_volume_linear(bus_index, percent / 100.0)
	)
	slider.gui_input.connect(_adjust_volume_with_controller.bind(slider))
	row.add_child(slider)
	sound_rows.add_child(row)
	return slider


func _adjust_volume_with_controller(event: InputEvent, slider: HSlider) -> void:
	if not (event is InputEventJoypadButton or event is InputEventJoypadMotion):
		return

	if event.is_action_pressed("ui_left"):
		slider.value -= slider.step
	elif event.is_action_pressed("ui_right"):
		slider.value += slider.step
	else:
		return

	slider.accept_event()
	
func _return_to_title() -> void:
	close()
	get_tree().change_scene_to_file.call_deferred("res://scenes/ui/title_screen.tscn")
	
func _back_from_accessibility() -> void:
	_open_pause_menu()
