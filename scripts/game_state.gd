
extends Node

signal xp_changed(current_xp: int, needed_xp: int)
signal leveled_up(new_level: int)

const XP_PER_LEVEL: int = 100
const MAP_SCENE := "res://scenes/main.tscn"
const FIGHT_SCENE := "res://scenes/fight_arena.tscn"

var level: int = 1
var xp: int = 0

var intro_done: bool = false
var first_fight_tutorial_done: bool = false

var fight_fish: FishType = null
var return_position: Variant = null
var current_map: String = MAP_SCENE
var catch_xp: int = 0
var _pending_fight_xp: int = 0


func get_xp_needed() -> int:
	return XP_PER_LEVEL * level


func add_xp(amount: int) -> void:
	if amount <= 0:
		return

	xp += amount

	while xp >= get_xp_needed():
		xp -= get_xp_needed()
		level += 1
		leveled_up.emit(level)

	xp_changed.emit(xp, get_xp_needed())


func start_fight(fish: FishType, player_position: Vector2, earned_catch_xp: int = 0) -> void:
	fight_fish = fish
	return_position = player_position
	catch_xp = earned_catch_xp
	_pending_fight_xp = 0
	get_tree().change_scene_to_file.call_deferred(FIGHT_SCENE)


func finish_fight(fight_xp: int) -> void:
	_pending_fight_xp = fight_xp
	catch_xp = 0
	get_tree().change_scene_to_file.call_deferred(current_map)


func take_fight_reward() -> int:
	var reward := _pending_fight_xp
	_pending_fight_xp = 0
	return reward


func go_to_map(scene_path: String) -> void:
	current_map = scene_path
	return_position = null
	get_tree().change_scene_to_file.call_deferred(scene_path)


func has_level(required: int) -> bool:
	return level >= required


func level_lock_message(required: int) -> String:
	return "You need to be level " + str(required) + " to go here. You are level " + str(level) + "."
