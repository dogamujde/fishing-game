extends Control

@onready var start_button: Button = $VBoxContainer/StartButton
@onready var settings_button: Button = $VBoxContainer/Settings
@onready var exit_button: Button = $VBoxContainer/Exit

@onready var tsmusic: AudioStreamPlayer = $TitleScreenMusic

func _ready() -> void:
	start_button.pressed.connect(_start_game)
	settings_button.pressed.connect(AccessibilityMenu.open)  # opens the same menu Esc opens in the game
	exit_button.pressed.connect(_exit_game)
	tsmusic.play()
	start_button.grab_focus()
  
func _start_game() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _exit_game() -> void:
	get_tree().quit()
