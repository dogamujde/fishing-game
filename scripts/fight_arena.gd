
extends Node2D
## Runs a fish fight. You win when the fish runs out of health, and it gets away if it hits you 3 times.

const MAX_HITS: int = 3
const DEFAULT_FISH := preload("res://Resources/Fish/Carp.tres")
const BATTLE_RESULT := preload("res://scripts/battle_result.gd")
const BOSS_INTRO := preload("res://scenes/ui/boss_intro.tscn")

var fight_over: bool = false
var _boss_intro: BossIntro
var _intro_camera_tween: Tween
var _fight_camera_position: Vector2
var _fight_camera_zoom: Vector2

@onready var player: Player = $Player
@onready var fish: FightFish = $FightFish
@onready var ground: TileMapLayer = $Ground
@onready var hearts: HBoxContainer = $HUD/Hearts
@onready var camera: Camera2D = $Player/Camera2D


func _ready() -> void:
	var cells := ground.get_used_rect()
	var tile := Vector2(ground.tile_set.tile_size)
	var bounds := Rect2(Vector2(cells.position) * tile, Vector2(cells.size) * tile)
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
		_play_boss_intro(fish as BossFish)
	else:
		_show_fight_tip()


func _show_fight_tip() -> void:
	TextBox.show_tip_once("fight", "Fight! Walk up to the fish and press J to attack. When a ! shows over the fish, it's about to charge, so press Space to dash out of the way.")


func _play_boss_intro(boss: BossFish) -> void:
	ground.modulate = Color("#b6addb")
	$Obstacles.modulate = Color("#c3acdb")
	$HUD.hide()
	player.can_move = false
	player.set_physics_process(false)
	boss.set_physics_process(false)
	boss.show_health_bar = false
	boss.queue_redraw()

	_boss_intro = BOSS_INTRO.instantiate() as BossIntro
	_boss_intro.finished.connect(_finish_boss_intro, CONNECT_ONE_SHOT)
	add_child(_boss_intro)

	AccessibilityMenu.reduce_motion_changed.connect(_on_reduce_motion_changed)
	if AccessibilityMenu.reduce_motion:
		return

	_fight_camera_position = camera.position
	_fight_camera_zoom = camera.zoom
	camera.zoom = _fight_camera_zoom * 1.35
	camera.global_position = boss.global_position.lerp(player.global_position, 0.35)
	_intro_camera_tween = create_tween().set_parallel().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_intro_camera_tween.tween_property(camera, "position", _fight_camera_position, 1.2).set_delay(BossIntro.LINE_DURATION)
	_intro_camera_tween.tween_property(camera, "zoom", _fight_camera_zoom, 1.2).set_delay(BossIntro.LINE_DURATION)


func _on_reduce_motion_changed(enabled: bool) -> void:
	if enabled:
		_restore_fight_camera()


func _restore_fight_camera() -> void:
	if not _intro_camera_tween:
		return
	_intro_camera_tween.kill()
	_intro_camera_tween = null
	camera.position = _fight_camera_position
	camera.zoom = _fight_camera_zoom
	camera.force_update_scroll()


func _dismiss_boss_intro() -> void:
	_boss_intro.hide()
	_boss_intro.queue_free()
	_boss_intro = null
	AccessibilityMenu.reduce_motion_changed.disconnect(_on_reduce_motion_changed)
	_restore_fight_camera()


func _finish_boss_intro() -> void:
	_dismiss_boss_intro()
	$HUD.show()
	player.can_move = true
	player.set_physics_process(true)
	fish.set_physics_process(true)
	var boss := fish as BossFish
	boss.show_health_bar = true
	boss.queue_redraw()
	_show_fight_tip()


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
	if _boss_intro:
		_dismiss_boss_intro()
	player.can_move = false
	player.set_physics_process(false)
	fish.set_physics_process(false)

	await get_tree().create_timer(0.6, false).timeout
	$HUD.hide()

	var fight_xp: int = fish.fish.xp if won else 0
	var layer := CanvasLayer.new()
	layer.layer = 5
	add_child(layer)

	var result := BATTLE_RESULT.new()
	result.name = "BattleResult"
	result.setup(won, fish.fish, GameState.catch_xp, fight_xp)
	result.confirmed.connect(GameState.finish_fight.bind(fight_xp), CONNECT_ONE_SHOT)
	layer.add_child(result)
