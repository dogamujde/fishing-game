extends Node

signal xp_changed(current_xp: int, needed_xp: int)
signal leveled_up(new_level: int)  # sent when the player reaches a new level
signal input_device_changed 

var using_controller := false

const XP_PER_LEVEL: int = 100  # each level needs this much more XP than the last one
const MAP_SCENE := "res://scenes/main.tscn"
const FIGHT_SCENE := "res://scenes/fight_arena.tscn"

var level: int = 1  # the player's current level
var xp: int = 0  # XP earned toward the next level

var intro_done: bool = false  # so the intro tips only show the first time the map loads
var fight_fish: FishType = null
var return_position: Variant = null
var current_map: String = MAP_SCENE  # the world the player is in, so fights send you back to it
var catch_xp: int = 0
var _pending_fight_xp: int = 0

var minimap_visible: bool = true

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


func _input(event: InputEvent) -> void:
	track_input_device(event)


func track_input_device(event: InputEvent) -> void:
	var controller := using_controller

	if event is InputEventJoypadButton and event.pressed:
		controller = true
	elif event is InputEventJoypadMotion and absf(event.axis_value) >= 0.5:
		controller = true
	elif event is InputEventKey and event.pressed and not event.echo:
		controller = false
	elif event is InputEventMouseButton and event.pressed:
		controller = false

	if controller != using_controller:
		using_controller = controller
		input_device_changed.emit()

func get_xp_needed() -> int:  # how much XP the current level needs
	return XP_PER_LEVEL * level


func add_xp(amount: int) -> void:  # gives the player XP, like after catching a fish
	if amount <= 0:  
		return 
	xp += amount
	while xp >= get_xp_needed():  # level up as many times as the XP allows
		xp -= get_xp_needed()  # use up the XP this level needed
		level += 1
		leveled_up.emit(level)  
	xp_changed.emit(xp, get_xp_needed())


func start_fight(fish: FishType, player_position: Vector2, earned_catch_xp: int = 0) -> void:
	fight_fish = fish
	return_position = player_position
	catch_xp = earned_catch_xp
	_pending_fight_xp = 0
	get_tree().change_scene_to_file.call_deferred(FIGHT_SCENE)  # deferred so it happens after this frame


func finish_fight(fight_xp: int, return_to_title: bool = false) -> void:
	_pending_fight_xp = fight_xp
	catch_xp = 0

	if return_to_title:
		fight_fish = null
		return_position = null
		current_map = MAP_SCENE
		get_tree().change_scene_to_file.call_deferred("res://scenes/ui/title_screen.tscn")
		return

	get_tree().change_scene_to_file.call_deferred(current_map)


func take_fight_reward() -> int:
	var reward := _pending_fight_xp
	_pending_fight_xp = 0
	return reward


func go_to_map(scene_path: String) -> void:  # moves the player to another world, like through the gate
	current_map = scene_path
	return_position = null
	get_tree().change_scene_to_file.call_deferred(scene_path)


# reusable level check, the gate uses 3 and the boss spot can use 5
func has_level(required: int) -> bool:
	return level >= required


# same locked message everywhere so it reads the same
func level_lock_message(required: int) -> String:
	return "You need to be level " + str(required) + " to go here. You are level " + str(level) + "."
	
func interact_button_text() -> String:
	return "A / ✕" if using_controller else "E"
