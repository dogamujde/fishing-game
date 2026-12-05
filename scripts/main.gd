extends Node2D
## Runs the game world: puts the player into the current area.

const MINIMAP := preload("res://scripts/minimap.gd")

@onready var player: Player = $Player
var area: MapArea


func _ready() -> void:
	for child in get_children():
		if child is MapArea:
			area = child

	if GameState.return_position != null:
		player.global_position = GameState.return_position
		GameState.return_position = null
	else:
		player.global_position = area.get_spawn_position()

	var bounds: Rect2 = area.get_bounds()
	var camera: Camera2D = player.get_node("Camera2D")
	camera.limit_left = int(bounds.position.x)
	camera.limit_top = int(bounds.position.y)
	camera.limit_right = int(bounds.end.x)
	camera.limit_bottom = int(bounds.end.y)

	var minimap := MINIMAP.new()
	$XpBar.add_child(minimap)
	minimap.setup(area, player)

	for child in area.get_children():
		if child is FishingSpot:
			child.fishing_done.connect(_on_fishing_done)

	GameState.xp_changed.connect(_on_xp_changed)
	GameState.leveled_up.connect(_on_leveled_up)

	if not GameState.intro_done:
		GameState.intro_done = true
		await _run_opening_tutorial()

	if GameState.current_map != GameState.MAP_SCENE:
		TextBox.show_tip_once(
			"new_world",
			"Welcome to the new world! The fish here are tougher but give more XP. The boss unlocks at level 5."
		)

	GameState.add_xp(GameState.take_fight_reward())


func _run_opening_tutorial() -> void:
	TextBox.show_message("Welcome! Press {interact} to read the next tip.")
	await TextBox.closed

	# Reset all four movement directions.
	player.reset_movement_tutorial()

	TextBox.show_message("Walk around in all four directions using {move}.")
	await TextBox.closed

	# Wait until all four directions have been pressed.
	await player.movement_tutorial_completed

	TextBox.show_message("Great! You've learned all four movement directions.")
	await TextBox.closed

	TextBox.show_message("When you're next to the water, press {interact} to fish.")
	await TextBox.closed

	TextBox.show_message("Every fish you catch gives you XP. Get enough XP and you'll level up!")
	await TextBox.closed


func _on_fishing_done(success: bool, fish: FishType, xp: int) -> void:
	if not success:
		TextBox.show_message("The fish got away...")
		return

	TextBox.show_message("You reeled in a " + fish.fish_name + "! +" + str(xp) + " XP")
	GameState.add_xp(xp)

	TextBox.show_message("Now you have to fight it!")
	await TextBox.closed

	GameState.start_fight(fish, player.global_position, xp)


func _on_xp_changed(current_xp: int, needed_xp: int) -> void:
	print("XP: ", current_xp, " / ", needed_xp)


func _on_leveled_up(new_level: int) -> void:
	print("Level up! You are now level ", new_level)
	TextBox.show_message("You reached level " + str(new_level) + "!")
