
extends Node2D
## Runs a fish fight. You win when the fish runs out of health,
## and it gets away if it hits you 3 times.

const MAX_HITS: int = 3
const DEFAULT_FISH := preload("res://Resources/Fish/Carp.tres")
const BATTLE_RESULT := preload("res://scripts/battle_result.gd")

var current_music: AudioStreamPlayer
var fight_over: bool = false

@onready var player: Player = $Player
@onready var fish: FightFish = $FightFish
@onready var ground: TileMapLayer = $Ground
@onready var hearts: HBoxContainer = $HUD/Hearts

@onready var sfx_victory: AudioStreamPlayer = $SFXVictory
@onready var sfx_lose: AudioStreamPlayer = $SFXLose
@onready var ftmusic: AudioStreamPlayer = $FightMusic
@onready var bsmusic: AudioStreamPlayer = $BossMusic

func _ready() -> void:
	var cells := ground.get_used_rect()
	var tile := Vector2(ground.tile_set.tile_size)
	var bounds := Rect2(
		Vector2(cells.position) * tile,
		Vector2(cells.size) * tile
	)

	var camera: Camera2D = player.get_node("Camera2D")

	camera.limit_left = int(bounds.position.x)
	camera.limit_top = int(bounds.position.y)
	camera.limit_right = int(bounds.end.x)
	camera.limit_bottom = int(bounds.end.y)

	var swim_area := Rect2(
		bounds.position + Vector2(28, 44),
		bounds.size - Vector2(56, 76)
	)
	
	
	var fish_type := GameState.fight_fish if GameState.fight_fish else DEFAULT_FISH
	
	current_music = bsmusic if fish_type.is_boss else ftmusic
	
	if fish_type.is_boss:
		fish.set_script(preload("res://scripts/boss_fish.gd"))

	fish.setup(fish_type, swim_area)
	fish.target = player
	
	if fish_type.is_boss:
		fish.set_arena_bounds(bounds)

	fish.defeated.connect(_on_fish_defeated)
	player.got_hit.connect(_on_player_got_hit)

	$HUD/Hearts.follow_target = player
	$HUD/Hearts.update_hearts(MAX_HITS, MAX_HITS)

	# Preserve the existing boss introduction.
	if fish_type.is_boss:
		await _play_boss_intro(camera)

	if fight_over:
		return
	
	current_music.play()

	# Only the very first fight receives the scripted tutorial.
	if not GameState.first_fight_tutorial_done:
		_run_first_fight_tutorial()
	else:
		TextBox.show_tip_once(
			"fight",
			"Fight! Walk up to the fish and press J to attack. When a ! shows over the fish, it's about to charge, so press Space to dash out of the way."
		)


# ==================================================
# FIRST FIGHT TUTORIAL
# ==================================================

func _run_first_fight_tutorial() -> void:

	# Mark the tutorial as used immediately.
	# This prevents it from repeating in later fights.
	GameState.first_fight_tutorial_done = true

	# Keep the fish completely stationary until the player attacks.
	fish.velocity = Vector2.ZERO
	fish.set_physics_process(false)

	player.fight_tutorial_stage = 1

	# STEP 1: Tell the player to approach and attack.
	TextBox.show_message(
		"Fight! Walk up to the fish and press J to attack."
	)

	await TextBox.closed

	if fight_over:
		return

	# Wait for the player to actually attack.
	await player.tutorial_attack_performed

	if fight_over:
		return

	# STEP 2: The fish performs a scripted charge toward the player.
	await _play_tutorial_charge()

	if fight_over:
		return

	# STEP 3: Freeze the action and explain the dodge.
	# TextBox pauses the game until the player closes the message.
	TextBox.show_message(
		"Quick! The fish is charging toward you! Press SPACE to dodge out of the way!"
	)

	await TextBox.closed

	if fight_over:
		return

	# Only now can the player dodge for the tutorial.
	player.fight_tutorial_stage = 3

	# Wait for an actual dodge.
	await player.tutorial_dash_performed

	if fight_over:
		return

	# STEP 4: Tutorial completed.
	player.fight_tutorial_stage = 4

	TextBox.show_message(
		"Nice work! You've learned how to attack and dodge. Keep fighting!"
	)

	await TextBox.closed

	if fight_over:
		return

	# Restore the fish's normal AI.
	fish.velocity = Vector2.ZERO
	fish.set_physics_process(true)


func _play_tutorial_charge() -> void:

	if not is_instance_valid(fish) or not is_instance_valid(player):
		return

	# Aim directly toward the player's current position.
	var direction := fish.global_position.direction_to(
		player.global_position
	)

	if direction == Vector2.ZERO:
		direction = Vector2.LEFT

	fish.sprite.flip_h = direction.x > 0

	# Move toward the player, but stop before reaching them.
	# This makes the charge dramatic without causing unavoidable damage.
	var distance := fish.global_position.distance_to(
		player.global_position
	)

	var safe_distance := 28.0
	var maximum_charge_distance := 60.0

	var charge_distance := minf(
		maxf(distance - safe_distance, 0.0),
		maximum_charge_distance
	)

	var destination := (
		fish.global_position + direction * charge_distance
	)

	fish.velocity = Vector2.ZERO

	# Smoothly accelerate the fish toward the player.
	var charge_tween := create_tween()

	charge_tween.set_trans(Tween.TRANS_QUAD)
	charge_tween.set_ease(Tween.EASE_IN)

	charge_tween.tween_property(
		fish,
		"global_position",
		destination,
		0.38
	)

	await charge_tween.finished

	fish.velocity = Vector2.ZERO


# ==================================================
# BOSS INTRO
# ==================================================

func _play_boss_intro(camera: Camera2D) -> void:
	ground.modulate = Color("#b6addb")
	$Obstacles.modulate = Color("#c3acdb")
	$HUD.hide()

	player.can_move = false
	fish.set_physics_process(false)

	camera.zoom = Vector2.ONE * 1.35
	camera.global_position = fish.global_position

	var intro := create_tween().set_parallel()
	intro.set_trans(Tween.TRANS_SINE)
	intro.set_ease(Tween.EASE_IN_OUT)

	intro.tween_property(
		camera,
		"position",
		Vector2.ZERO,
		0.65
	).set_delay(0.3)

	intro.tween_property(
		camera,
		"zoom",
		Vector2.ONE,
		0.65
	).set_delay(0.3)

	await intro.finished

	if fight_over:
		return

	$HUD.show()

	player.can_move = true
	fish.set_physics_process(true)


# ==================================================
# FIGHT RESULTS
# ==================================================

func _on_player_got_hit(total_hits: int) -> void:
	if fight_over:
		return

	var hits_left := maxi(MAX_HITS - total_hits, 0)

	$HUD/Hearts.update_hearts(hits_left, MAX_HITS)

	if hits_left == 0:
		_end_fight(false)


func _on_fish_defeated() -> void:
	_end_fight(true)


func _end_fight(won: bool) -> void:
	if fight_over:
		return

	fight_over = true

	player.can_move = false
	player.set_physics_process(false)

	fish.set_physics_process(false)
	
	if current_music:
		var fade := create_tween()
		fade.tween_property(current_music, "volume_db", -40.0, 0.5)
	
	await get_tree().create_timer(0.6, false).timeout

	$HUD.hide()
	
	if won:
		sfx_victory.play()
	else:
		sfx_lose.play()

	
	var fight_xp: int = fish.fish.xp if won else 0

	var layer := CanvasLayer.new()
	layer.layer = 5
	add_child(layer)

	var result := BATTLE_RESULT.new()
	result.name = "BattleResult"

	result.setup(
		won,
		fish.fish,
		GameState.catch_xp,
		fight_xp
	)

	result.confirmed.connect(
		GameState.finish_fight.bind(fight_xp),
		CONNECT_ONE_SHOT
	)

	layer.add_child(result)
