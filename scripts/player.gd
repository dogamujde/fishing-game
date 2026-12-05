
class_name Player
extends CharacterBody2D

@export var speed: float = 120.0
@export var dodge_enabled: bool = false
@export var dodge_speed: float = 360.0
@export var dodge_time: float = 0.15
@export var dodge_cooldown: float = 0.5
@export var attack_enabled: bool = false
@export var attack_damage: int = 1
@export var attack_cooldown: float = 0.3

# Stamina settings.
@export var max_stamina: float = 100.0
@export var attack_stamina_cost: float = 20.0
@export var dash_stamina_cost: float = 50.0
@export var stamina_regen_rate: float = 15.0

# Stamina bar appearance.
@export var stamina_bar_width: float = 44.0
@export var stamina_bar_height: float = 6.0
@export var stamina_bar_offset: Vector2 = Vector2(-22, -31)

var stamina: float = 100.0

signal stamina_changed(current: float, maximum: float)
signal stamina_failed

var stamina_bar: ProgressBar
var stamina_flash_tween: Tween

# Temporary immunity after taking damage.
@export var damage_immunity_time: float = 1.2
@export var immunity_flash_speed: float = 0.08

# Extra grace period after getting hit.
@export var hit_grace_time: float = 0.6
var grace_timer: float = 0.0

# Hitstop effects.
@export var hitstop_on_hit: float = 0.05
@export var hitstop_on_hurt: float = 0.08

# Remember a dodge press briefly.
@export var dodge_buffer_time: float = 0.12
var dodge_buffer: float = 0.0

signal got_hit(total_hits: int)
signal movement_tutorial_completed
signal tutorial_attack_performed
signal tutorial_dash_performed

var hits_taken: int = 0
var can_move: bool = true

var tutorial_movement_complete: bool = true

var movement_keys_pressed: Dictionary = {
	"move_up": false,
	"move_left": false,
	"move_down": false,
	"move_right": false
}

# First-fight tutorial stages:
# 0 = normal gameplay
# 1 = waiting for the player to attack
# 2 = fish is charging; dodge is temporarily disabled
# 3 = waiting for the player to dodge
# 4 = tutorial completed
var fight_tutorial_stage: int = 0

const WALK_SEQUENCE := [0, 1, 0, 2]

@export var walk_fps: float = 8.0

@onready var sprite: Sprite2D = $Sprite2D

var facing_row: int = 0
var anim_time: float = 0.0

var is_invincible: bool = false
var is_dodging: bool = false

var dodge_dir: Vector2 = Vector2.RIGHT
var dodge_timer: float = 0.0
var cooldown_timer: float = 0.0
var attack_timer: float = 0.0
var facing: Vector2 = Vector2.RIGHT

# Damage immunity is separate from dodge immunity.
var damage_immunity_timer: float = 0.0
var immunity_flash_timer: float = 0.0
var immunity_visible: bool = true

@onready var attack_hitbox: Area2D = $AttackHitbox
@onready var fishing_sprite: AnimatedSprite2D = $FishingSprite
@onready var combat_sprite: AnimatedSprite2D = $CombatSprite
@onready var sfx_attack: AudioStreamPlayer = $SFXAttack
@onready var sfx_dash: AudioStreamPlayer = $SFXDash
@onready var sfx_hurt: AudioStreamPlayer = $SFXHurt
@onready var sfx_cast: AudioStreamPlayer = $SFXCast

var fishing_direction: String


# -----------------------------------------
# INITIALIZATION
# -----------------------------------------

func _ready() -> void:
	stamina = max_stamina

	stamina_changed.connect(_on_stamina_changed)
	stamina_failed.connect(_flash_stamina_bar)

	_create_stamina_bar()
	_update_stamina_bar()
	_update_stamina_visibility()


# -----------------------------------------
# STAMINA BAR
# -----------------------------------------

func _create_stamina_bar() -> void:
	stamina_bar = ProgressBar.new()

	stamina_bar.name = "StaminaBar"
	stamina_bar.min_value = 0.0
	stamina_bar.max_value = max_stamina
	stamina_bar.value = stamina
	stamina_bar.show_percentage = false

	stamina_bar.position = stamina_bar_offset
	stamina_bar.size = Vector2(
		stamina_bar_width,
		stamina_bar_height
	)

	stamina_bar.custom_minimum_size = Vector2(
		stamina_bar_width,
		stamina_bar_height
	)

	stamina_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stamina_bar.z_index = 20

	# Hide the stamina bar outside combat.
	stamina_bar.visible = false

	# Dark background.
	var background_style := StyleBoxFlat.new()
	background_style.bg_color = Color(0.08, 0.08, 0.08, 0.9)

	background_style.corner_radius_top_left = 3
	background_style.corner_radius_top_right = 3
	background_style.corner_radius_bottom_left = 3
	background_style.corner_radius_bottom_right = 3

	# Green stamina fill.
	var fill_style := StyleBoxFlat.new()
	fill_style.bg_color = Color(0.2, 0.85, 0.35, 1.0)

	fill_style.corner_radius_top_left = 3
	fill_style.corner_radius_top_right = 3
	fill_style.corner_radius_bottom_left = 3
	fill_style.corner_radius_bottom_right = 3

	stamina_bar.add_theme_stylebox_override(
		"background",
		background_style
	)

	stamina_bar.add_theme_stylebox_override(
		"fill",
		fill_style
	)

	add_child(stamina_bar)


func _update_stamina_bar() -> void:
	if not is_instance_valid(stamina_bar):
		return

	stamina_bar.max_value = max_stamina
	stamina_bar.value = stamina


func _update_stamina_visibility() -> void:
	if not is_instance_valid(stamina_bar):
		return

	# Show stamina whenever combat abilities are enabled.
	stamina_bar.visible = attack_enabled or dodge_enabled


func _on_stamina_changed(_current: float, _maximum: float) -> void:
	_update_stamina_bar()


func _flash_stamina_bar() -> void:
	if not is_instance_valid(stamina_bar):
		return

	# Stop an existing flash if the player tries again.
	if stamina_flash_tween != null and stamina_flash_tween.is_running():
		stamina_flash_tween.kill()

	stamina_bar.modulate = Color.WHITE

	stamina_flash_tween = create_tween()

	# Flash red twice.
	for i in range(2):
		stamina_flash_tween.tween_property(
			stamina_bar,
			"modulate",
			Color(1.0, 0.15, 0.15, 1.0),
			0.12
		)

		stamina_flash_tween.tween_property(
			stamina_bar,
			"modulate",
			Color.WHITE,
			0.12
		)


# -----------------------------------------
# STAMINA SYSTEM
# -----------------------------------------

func _use_stamina(amount: float) -> bool:
	if stamina < amount:
		stamina_failed.emit()
		return false

	stamina = maxf(stamina - amount, 0.0)
	stamina_changed.emit(stamina, max_stamina)

	return true


func _regenerate_stamina(delta: float) -> void:
	if stamina < max_stamina:
		stamina = minf(
			stamina + stamina_regen_rate * delta,
			max_stamina
		)

		stamina_changed.emit(stamina, max_stamina)


# -----------------------------------------
# TUTORIAL
# -----------------------------------------

func reset_movement_tutorial() -> void:
	tutorial_movement_complete = false

	for action in movement_keys_pressed:
		movement_keys_pressed[action] = false


# -----------------------------------------
# FISHING
# -----------------------------------------

func cast_fishing_rod(direction: Vector2) -> void:
	if direction != Vector2.ZERO:
		facing = direction
		_update_animation(direction, 0.0)
		_update_animation(Vector2.ZERO, 0.0)

	fishing_direction = ["front", "back", "side"][facing_row]
	fishing_sprite.flip_h = facing_row == 2 and sprite.flip_h
	fishing_sprite.position = Vector2(0, -1)

	if facing_row == 2:
		fishing_sprite.position.x = -6 if fishing_sprite.flip_h else 6

	sprite.hide()
	fishing_sprite.show()
	sfx_cast.play()
	fishing_sprite.play(fishing_direction + "_cast")
	await fishing_sprite.animation_finished


func wait_for_fishing_result() -> void:
	fishing_sprite.play(fishing_direction + "_wait")


func reel_in_fish() -> void:
	fishing_sprite.play(fishing_direction + "_catch")
	await fishing_sprite.animation_finished


func stop_fishing_animation() -> void:
	fishing_sprite.stop()
	fishing_sprite.hide()
	sprite.show()


# -----------------------------------------
# INPUT
# -----------------------------------------

func _input(event: InputEvent) -> void:
	if not tutorial_movement_complete and event.is_action_pressed("interact"):
		get_viewport().set_input_as_handled()


# -----------------------------------------
# PHYSICS PROCESS
# -----------------------------------------

func _physics_process(delta: float) -> void:
	# Update stamina bar visibility based on combat permissions.
	_update_stamina_visibility()

	# Regenerate stamina over time.
	_regenerate_stamina(delta)

	cooldown_timer = maxf(cooldown_timer - delta, 0.0)
	attack_timer = maxf(attack_timer - delta, 0.0)

	# Update temporary damage immunity.
	_update_damage_immunity(delta)

	# Update the extra hit grace period.
	if grace_timer > 0.0:
		grace_timer = maxf(grace_timer - delta, 0.0)

	# Save dodge presses before early returns.
	dodge_buffer = maxf(dodge_buffer - delta, 0.0)

	if dodge_enabled and Input.is_action_just_pressed("dodge"):
		dodge_buffer = dodge_buffer_time

	if not can_move:
		_end_dodge()
		velocity = Vector2.ZERO
		_update_animation(Vector2.ZERO, delta)
		return

	if is_dodging:
		dodge_timer -= delta
		velocity = dodge_dir * dodge_speed
		move_and_slide()

		if dodge_timer <= 0.0:
			_end_dodge()

		return

	if not tutorial_movement_complete:
		_check_movement_tutorial()

	var input_dir := Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	if input_dir != Vector2.ZERO:
		facing = input_dir

	attack_hitbox.position = facing * 20.0

	# Respect tutorial restrictions on dodging.
	var can_dash_for_tutorial := (
		fight_tutorial_stage != 1
		and fight_tutorial_stage != 2
	)

	# Dodge using the buffered input.
	if (
		tutorial_movement_complete
		and dodge_enabled
		and can_dash_for_tutorial
		and dodge_buffer > 0.0
		and cooldown_timer <= 0.0
	):
		dodge_buffer = 0.0
		_start_dodge()
		return

	# Attack.
	if tutorial_movement_complete and attack_enabled:
		if Input.is_action_just_pressed("action") and attack_timer <= 0.0:
			_attack()

	velocity = input_dir * speed
	move_and_slide()
	_update_animation(input_dir, delta)


# -----------------------------------------
# DAMAGE IMMUNITY
# -----------------------------------------

func _update_damage_immunity(delta: float) -> void:
	if damage_immunity_timer <= 0.0:
		return

	damage_immunity_timer = maxf(
		damage_immunity_timer - delta,
		0.0
	)

	# Do not override the dodge's own transparency.
	if is_dodging:
		return

	immunity_flash_timer -= delta

	if immunity_flash_timer <= 0.0:
		immunity_flash_timer = immunity_flash_speed
		immunity_visible = not immunity_visible

		modulate.a = 1.0 if immunity_visible else 0.35

	if damage_immunity_timer <= 0.0:
		modulate.a = 1.0
		immunity_visible = true
		is_invincible = false


# -----------------------------------------
# MOVEMENT TUTORIAL
# -----------------------------------------

func _check_movement_tutorial() -> void:
	var actions := [
		"move_up",
		"move_left",
		"move_down",
		"move_right"
	]

	for action in actions:
		if Input.is_action_just_pressed(action):
			movement_keys_pressed[action] = true

	var all_pressed := true

	for action in actions:
		if not movement_keys_pressed[action]:
			all_pressed = false
			break

	if all_pressed:
		tutorial_movement_complete = true
		movement_tutorial_completed.emit()


# -----------------------------------------
# ANIMATION
# -----------------------------------------

func _update_animation(dir: Vector2, delta: float) -> void:
	if dir == Vector2.ZERO:
		anim_time = 0.0
		sprite.frame = facing_row * 3
		sprite.offset.y = 0
		return

	if absf(dir.x) > absf(dir.y):
		facing_row = 2
		sprite.flip_h = dir.x < 0
	else:
		facing_row = 0 if dir.y > 0 else 1
		sprite.flip_h = false

	anim_time += delta * walk_fps

	var col: int = WALK_SEQUENCE[int(anim_time) % WALK_SEQUENCE.size()]

	sprite.frame = facing_row * 3 + col
	sprite.offset.y = -2 if col != 0 else 0


# -----------------------------------------
# DODGING
# -----------------------------------------

func _start_dodge() -> void:
	# Check stamina before starting a dash.
	if not _use_stamina(dash_stamina_cost):
		return

	is_dodging = true
	is_invincible = true

	dodge_dir = facing
	dodge_timer = dodge_time
	cooldown_timer = dodge_time + dodge_cooldown

	modulate.a = 0.5

	sfx_dash.play()

	_play_combat_animation(
		"dodge",
		0.15 / maxf(dodge_time, 0.001)
	)

	if fight_tutorial_stage == 3:
		fight_tutorial_stage = 4
		tutorial_dash_performed.emit()


func _end_dodge() -> void:
	var was_dodging := is_dodging

	is_dodging = false

	# Keep immunity active if the player was recently hit.
	is_invincible = damage_immunity_timer > 0.0

	if damage_immunity_timer > 0.0:
		modulate.a = 1.0 if immunity_visible else 0.35
	else:
		modulate.a = 1.0

	if was_dodging:
		_stop_combat_animation()


# -----------------------------------------
# ATTACKING
# -----------------------------------------

func _attack() -> void:
	# Check stamina before attacking.
	if not _use_stamina(attack_stamina_cost):
		return

	attack_timer = attack_cooldown

	_play_combat_animation("attack")
	sfx_attack.play()

	print("attack")

	for body in attack_hitbox.get_overlapping_bodies():
		if body != self and body.has_method("take_hit"):
			body.take_hit(attack_damage)

			# No hitstop when the fish blocks the attack.
			if body.get("guard_active") != true:
				_hitstop(hitstop_on_hit)

	if fight_tutorial_stage == 1:
		fight_tutorial_stage = 2
		tutorial_attack_performed.emit()


# -----------------------------------------
# COMBAT ANIMATIONS
# -----------------------------------------

func _play_combat_animation(action: String, playback_speed: float = 1.0) -> void:
	_update_animation(facing, 0.0)

	var direction: String = ["front", "back", "side"][facing_row]

	combat_sprite.flip_h = sprite.flip_h

	sprite.hide()
	combat_sprite.show()
	combat_sprite.stop()
	combat_sprite.play(direction + "_" + action, playback_speed)


func _on_combat_animation_finished() -> void:
	if not is_dodging:
		_stop_combat_animation()


func _stop_combat_animation() -> void:
	combat_sprite.stop()
	combat_sprite.hide()
	sprite.show()


# -----------------------------------------
# PLAYER DAMAGE
# -----------------------------------------

func take_damage() -> void:
	# Ignore hits during dodge or either temporary immunity period.
	if (
		is_invincible
		or damage_immunity_timer > 0.0
		or grace_timer > 0.0
	):
		print("Damage ignored: player is invulnerable.")
		return

	hits_taken += 1

	# Start temporary immunity.
	damage_immunity_timer = damage_immunity_time
	grace_timer = hit_grace_time

	immunity_flash_timer = 0.0
	immunity_visible = true
	is_invincible = true
	modulate.a = 1.0

	sfx_hurt.play()
	_hitstop(hitstop_on_hurt)

	print("player got hit, total hits: ", hits_taken)

	got_hit.emit(hits_taken)


# -----------------------------------------
# HITSTOP
# -----------------------------------------

func _hitstop(duration: float) -> void:
	# Slow the whole game way down for a moment.
	Engine.time_scale = 0.05

	# Timer ignores time scale and resets through Engine.
	get_tree().create_timer(
		duration,
		true,
		false,
		true
	).timeout.connect(Engine.set.bind("time_scale", 1.0))
