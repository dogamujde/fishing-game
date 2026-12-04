
extends Node2D
## Runs a fish fight. You win when the fish runs out of health, and it gets away if it hits you 3 times.

const MAX_HITS: int = 3
const DEFAULT_FISH := preload("res://Resources/Fish/Carp.tres")
const BATTLE_RESULT := preload("res://scripts/battle_result.gd")

var fight_over: bool = false

@onready var player: Player = $Player
@onready var fish: FightFish = $FightFish
@onready var ground: TileMapLayer = $Ground
@onready var hearts: HBoxContainer = $HUD/Hearts
@onready var dodge_meter: ProgressBar = $HUD/DodgeMeter


func _ready() -> void:
	var cells := ground.get_used_rect()
	var tile := Vector2(ground.tile_set.tile_size)
	var bounds := Rect2(Vector2(cells.position) * tile, Vector2(cells.size) * tile)
	var camera: Camera2D = player.get_node("Camera2D")
	camera.limit_left = int(bounds.position.x)
	camera.limit_top = int(bounds.position.y)
	camera.limit_right = int(bounds.end.x)
	camera.limit_bottom = int(bounds.end.y)

	var swim_area := Rect2(bounds.position + Vector2(28, 44), bounds.size - Vector2(56, 76))
	var fish_type := GameState.fight_fish if GameState.fight_fish else DEFAULT_FISH

	# Use boss behavior only for the boss fish.
	if fish_type.is_boss:
		fish.set_script(preload("res://scripts/boss_fish.gd"))

	fish.setup(fish_type, swim_area)
	fish.target = player
	fish.defeated.connect(_on_fish_defeated)
	player.got_hit.connect(_on_player_got_hit)
	$HUD/Hearts.follow_target = player
	$HUD/Hearts.update_hearts(MAX_HITS, MAX_HITS)

	if fish_type.is_boss:
		_play_boss_intro(camera)
	else:
		TextBox.show_tip_once("fight", "Fight! Walk up to the fish and press {attack} to attack. When a ! shows over the fish, it's about to charge, so press {dodge} to dash out of the way.")

func _process(_delta: float) -> void:
	var full_cooldown := maxf(player.dodge_time + player.dodge_cooldown, 0.001)
	dodge_meter.value = 1.0 - clampf(player.cooldown_timer / full_cooldown, 0.0, 1.0)

	var heart_size := hearts.get_combined_minimum_size()
	dodge_meter.position = (hearts.position + Vector2(
		(heart_size.x - dodge_meter.size.x) / 2.0,
		heart_size.y + 1.0
	)).round()

func _play_boss_intro(camera: Camera2D) -> void:
	ground.modulate = Color("#b6addb")
	$Obstacles.modulate = Color("#c3acdb")
	$HUD.hide()
	player.can_move = false
	fish.set_physics_process(false)
	camera.zoom = Vector2.ONE * 1.35
	camera.global_position = fish.global_position

	var intro := create_tween().set_parallel().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	intro.tween_property(camera, "position", Vector2.ZERO, 0.65).set_delay(0.3)
	intro.tween_property(camera, "zoom", Vector2.ONE, 0.65).set_delay(0.3)
	await intro.finished

	if fight_over:
		return

	$HUD.show()
	player.can_move = true
	fish.set_physics_process(true)
	
	TextBox.show_tip_once(
		"codfather_intro",
		"You've reached the Codfather. Watch for its three signature attacks. Press {interact} to see what’s coming."
	)
	TextBox.show_tip_once(
		"boss_charge",
		"CHARGE! The Codfather will wind up then rush toward you. Get out of its path! Press {interact} to continue.",
		preload("res://assets/boss_tutorial/boss_charge_warning.png"),
		preload("res://assets/boss_tutorial/boss_charge.png")
	)
	TextBox.show_tip_once(
		"boss_bubbles",
		"BUBBLE BARRAGE! The Codfather fires a spread of bubbles toward you. Watch for extra bubbles when it gets enraged! Press {interact} to continue.",
		preload("res://assets/boss_tutorial/bubble_barrage_warning.png"),
		preload("res://assets/boss_tutorial/bubble_barrage_shot.png")
	)
	TextBox.show_tip_once(
		"boss_splash",
		"MEGA SPLASH! The Codfather sends out a shockwave that expands in a ring. Keep your distance when you see it wind up! Press {interact} to fight.",
		preload("res://assets/boss_tutorial/mega_splash_warning.png"),
		preload("res://assets/boss_tutorial/mega_splash_shot.png")
	)


func _on_player_got_hit(total_hits: int) -> void:
	if fight_over:
		return

	var hits_left := maxi(MAX_HITS - total_hits, 0)
	$HUD/Hearts.update_hearts(hits_left, MAX_HITS)

	if hits_left == 0:
		_end_fight(fish.hp <= 0)


func _on_fish_defeated() -> void:
	_end_fight(true)


func _end_fight(won: bool) -> void:
	if fight_over:
		return

	fight_over = true
	player.can_move = false
	player.set_physics_process(false)
	fish.set_physics_process(false)

	await get_tree().create_timer(0.6, false).timeout
	$HUD.hide()

	var fight_xp: int = fish.fish.xp if won else 0
	var boss_victory := won and fish.fish.is_boss
	print("Fish: ", fish.fish.fish_name, " | Is boss: ", fish.fish.is_boss, " | Won: ", won)
	var layer := CanvasLayer.new()
	layer.layer = 5
	add_child(layer)

	var result := BATTLE_RESULT.new()
	result.name = "BattleResult"
	result.setup(won, fish.fish, GameState.catch_xp, fight_xp, boss_victory)
	result.confirmed.connect(
		GameState.finish_fight.bind(fight_xp, boss_victory),
		CONNECT_ONE_SHOT
	)
	layer.add_child(result)
