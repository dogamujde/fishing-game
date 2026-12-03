class_name FightFish
extends CharacterBody2D
## Regular fish combat. Boss behavior remains in boss_fish.gd.

signal defeated

enum State {
	SWIM,
	WINDUP,
	CHARGE,
	REST,
	SPECIAL_WINDUP,
	SPECIAL,
	SPECIAL_PAUSE
}

@export var swim_speed: float = 40.0

var fish: FishType = null
var target: Player = null
var swim_area := Rect2(28, 44, 264, 116)

var max_hp: int = 5
var hp: int = 5

var swim_target: Vector2
var swim_timer: float = 0.0
var hurt_timer: float = 0.0
var anim_time: float = 0.0
var style_time: float = 0.0

var motion := FishMotion.new()

var state: State = State.SWIM
var state_time: float = 0.0
var attack_timer: float = 0.0

var charge_dir := Vector2.ZERO

var attack_every: float = 3.0
var windup_time: float = 1.0
var normal_windup_time: float = 1.0
var charge_speed: float = 150.0
var charge_duration: float = 0.5
var rest_duration: float = 0.7

var swim_pick_min: float = 1.5
var swim_pick_max: float = 3.0
var swim_speed_scale: float = 1.0

var ability_cooldown: float = 0.0
var warning_text: String = "CHARGE!"

# New World combat tuning.
var new_world_fish: bool = false

# Retreat behavior.
var retreating: bool = false
var retreat_health_percent: float = 0.35
var retreat_distance: float = 45.0
var retreat_cooldown: float = 0.0
var retreat_cooldown_duration: float = 4.5

# CARP: Bubble Shield.
var guard_active: bool = false
var guard_timer: float = 0.0

# BASS: Independent Double Dash.
var special_dash_count: int = 0
var special_dash_hit: bool = false

# PIKE: Independent Shockwave.
var shockwave_active: bool = false
var shockwave_radius: float = 0.0
var shockwave_previous_radius: float = 0.0
var shockwave_hit: bool = false
var shockwave_duration: float = 0.65

# Camera shake.
var camera_shake_tween: Tween

const PIKE_SHOCKWAVE_SPEED := 65.0
const PIKE_SHOCKWAVE_MAX_RADIUS := 42.0

const SPECIAL_WINDUP_TIME := 0.8
const BASS_SPECIAL_DASH_SPEED := 205.0
const BASS_SPECIAL_DASH_DURATION := 0.25
const BASS_SPECIAL_DASH_PAUSE := 0.2

@onready var sprite: Sprite2D = $Sprite2D


# ==================================================
# INITIALIZATION
# ==================================================

func setup(fish_type: FishType, area: Rect2) -> void:

	fish = fish_type
	swim_area = area

	# Slightly more health for regular fish.
	max_hp = 5 + roundi(fish.difficulty * 5.0)
	hp = max_hp

	attack_every = lerpf(4.2, 3.4, fish.difficulty)
	windup_time = lerpf(1.2, 0.9, fish.difficulty)
	charge_speed = lerpf(130.0, 175.0, fish.difficulty)

	charge_duration = 0.48
	rest_duration = 0.75

	swim_speed_scale = 1.0
	swim_pick_min = 1.5
	swim_pick_max = 3.0

	new_world_fish = _is_new_world_fish()

	match fish.pattern:

		FishType.MovePattern.SMOOTH:
			# CARP: Defensive, with a bubble shield.
			swim_speed_scale = 0.72
			attack_every += 0.85
			windup_time += 0.18
			charge_speed *= 0.90

			charge_duration = 0.55
			rest_duration = 1.15

			swim_pick_min = 2.2
			swim_pick_max = 3.6

			ability_cooldown = 6.0

		FishType.MovePattern.DARTY:
			# BASS: Fast movement and double dash.
			swim_speed_scale = 1.2
			attack_every *= 0.95
			windup_time *= 0.95
			charge_speed *= 1.08

			charge_duration = 0.38
			rest_duration = 0.70

			swim_pick_min = 0.8
			swim_pick_max = 1.4

			ability_cooldown = 5.0

		FishType.MovePattern.SINK_RISE:
			# PIKE: Aggressive predator.
			swim_speed_scale = 1.05
			attack_every += 0.15
			windup_time += 0.08
			charge_speed *= 1.08

			charge_duration = 0.52
			rest_duration = 0.72

			swim_pick_min = 1.2
			swim_pick_max = 1.9

			ability_cooldown = 7.0

		FishType.MovePattern.CHAOTIC:
			# Unpredictable fish.
			swim_speed_scale = 1.25
			attack_every *= 0.85
			windup_time *= 0.85
			charge_speed *= 1.12

			charge_duration = 0.42
			rest_duration = 0.45

			swim_pick_min = 0.45
			swim_pick_max = 1.0

			ability_cooldown = 5.0

	# Slightly increase attack frequency.
	attack_every *= 0.90

	# New World fish get additional opportunities to attack.
	if new_world_fish:
		attack_every *= 0.85
		windup_time *= 0.90
		rest_duration *= 0.90
		ability_cooldown *= 0.85

	normal_windup_time = windup_time

	if new_world_fish:
		attack_timer = minf(attack_every * 0.45, 1.4)
		ability_cooldown = minf(ability_cooldown, 2.0)
	else:
		attack_timer = attack_every + 0.5

	motion.frames = fish.motion_frames

	var idle_texture := motion.sample(0.0, false)

	if idle_texture or fish.sprite_texture:
		sprite.texture = idle_texture if idle_texture else fish.sprite_texture
		sprite.scale = Vector2.ONE * 1.25

	sprite.modulate = (
		Color.WHITE
		if idle_texture or fish.sprite_texture
		else fish.tint
	)

	queue_redraw()


func _is_new_world_fish() -> bool:
	if fish == null:
		return false

	for area_name in fish.allowed_areas:
		var normalized := area_name.to_lower().replace(" ", "_")

		if (
			"new" in normalized
			or "second" in normalized
			or "world2" in normalized
			or "world_2" in normalized
			or "area2" in normalized
		):
			return true

	return false


func _ready() -> void:
	swim_target = position


# ==================================================
# MAIN UPDATE
# ==================================================

func _physics_process(delta: float) -> void:

	anim_time += delta
	style_time += delta

	sprite.position.y = round(sin(anim_time * 8.0))

	if hp <= 0:
		return

	ability_cooldown = maxf(ability_cooldown - delta, 0.0)
	retreat_cooldown = maxf(retreat_cooldown - delta, 0.0)

	if guard_active:
		guard_timer -= delta

		if guard_timer <= 0.0:
			guard_active = false
			queue_redraw()

	if shockwave_active:
		_update_shockwave(delta)

	var motion_texture := motion.sample(
		delta,
		state == State.CHARGE or state == State.SPECIAL
	)

	if motion_texture and sprite.texture != motion_texture:
		sprite.texture = motion_texture

	if hurt_timer > 0.0:
		hurt_timer -= delta
		return

	state_time += delta

	match state:

		State.SWIM:
			_swim(delta)

		State.WINDUP:
			_windup()

		State.CHARGE:
			_charge()

		State.REST:
			velocity = Vector2.ZERO

			if state_time >= rest_duration:
				_set_state(State.SWIM)

		State.SPECIAL_WINDUP:
			_special_windup()

		State.SPECIAL:
			_special()

		State.SPECIAL_PAUSE:
			velocity = Vector2.ZERO

			if state_time >= BASS_SPECIAL_DASH_PAUSE:
				_start_bass_special_dash()

	queue_redraw()


# ==================================================
# RETREAT DESTINATION
# ==================================================

func _begin_retreat() -> void:

	if not target:
		return

	var away_direction := target.global_position.direction_to(
		global_position
	)

	if away_direction == Vector2.ZERO:
		away_direction = position.direction_to(swim_area.get_center())

	if away_direction == Vector2.ZERO:
		away_direction = Vector2.RIGHT

	var destination := position + away_direction * retreat_distance

	# Keep the retreat destination inside the swimming area.
	var min_x := swim_area.position.x + 10.0
	var max_x := swim_area.end.x - 10.0
	var min_y := swim_area.position.y + 10.0
	var max_y := swim_area.end.y - 10.0

	destination.x = clampf(destination.x, min_x, max_x)
	destination.y = clampf(destination.y, min_y, max_y)

	# If the player is against a wall, try moving toward the middle instead.
	if position.distance_to(destination) < 15.0:

		away_direction = position.direction_to(swim_area.get_center())

		if away_direction == Vector2.ZERO:
			away_direction = Vector2.RIGHT

		destination = position + away_direction * retreat_distance

		destination.x = clampf(destination.x, min_x, max_x)
		destination.y = clampf(destination.y, min_y, max_y)

	swim_target = destination
	swim_timer = 2.0


# ==================================================
# SWIMMING
# ==================================================

func _swim(delta: float) -> void:

	swim_timer -= delta

	# Finish the short retreat once the fish reaches its destination.
	if retreating and position.distance_to(swim_target) < 5.0:
		retreating = false
		retreat_cooldown = retreat_cooldown_duration
		swim_timer = 0.0

	if swim_timer <= 0.0 or position.distance_to(swim_target) < 4.0:

		if retreating and target:
			_begin_retreat()

		else:

			# Choose a destination slightly inside the movement boundaries.
			swim_target.x = randf_range(
				swim_area.position.x + 8.0,
				swim_area.end.x - 8.0
			)

			if fish.pattern == FishType.MovePattern.SINK_RISE:

				var vertical_phase := sin(style_time * 1.35)

				swim_target.y = lerpf(
					swim_area.position.y + 12.0,
					swim_area.end.y - 12.0,
					(vertical_phase + 1.0) * 0.5
				)

			else:

				swim_target.y = randf_range(
					swim_area.position.y + 8.0,
					swim_area.end.y - 8.0
				)

			swim_timer = randf_range(
				swim_pick_min,
				swim_pick_max
			)

	var dir := position.direction_to(swim_target)

	if fish.pattern == FishType.MovePattern.DARTY:

		dir = (
			dir + Vector2(
				0.0,
				sin(style_time * 10.0) * 0.32
			)
		).normalized()

	elif fish.pattern == FishType.MovePattern.CHAOTIC:

		# Smooth variation instead of random direction changes.
		dir = (
			dir + Vector2(
				sin(style_time * 4.0) * 0.2,
				cos(style_time * 5.0) * 0.2
			)
		).normalized()

	sprite.flip_h = dir.x > 0

	var current_speed := swim_speed * swim_speed_scale

	if retreating:
		current_speed *= 1.2

	velocity = dir * current_speed
	move_and_slide()

	# If the fish reaches its retreat destination, resume normal swimming.
	if retreating and position.distance_to(swim_target) < 7.0:
		retreating = false
		retreat_cooldown = retreat_cooldown_duration
		swim_timer = 0.0

	attack_timer -= delta

	if not target:
		return

	# Special attacks get priority when ready.
	var special_gate := 0.45 if new_world_fish else 1.25

	if ability_cooldown <= 0.0 and attack_timer > special_gate:
		_start_special_ability()
		return

	# Regular charge.
	if attack_timer <= 0.0:
		warning_text = "CHARGE!"
		_set_state(State.WINDUP)


# ==================================================
# SPECIAL ABILITY SELECTION
# ==================================================

func _start_special_ability() -> void:

	match fish.pattern:

		FishType.MovePattern.SMOOTH:
			warning_text = "BUBBLE SHIELD!"
			ability_cooldown = 8.0 if new_world_fish else 13.0

		FishType.MovePattern.DARTY:
			warning_text = "DOUBLE DASH!"
			ability_cooldown = 7.5 if new_world_fish else 12.0
			special_dash_count = 0
			special_dash_hit = false

		FishType.MovePattern.SINK_RISE:
			warning_text = "SHOCKWAVE!"
			ability_cooldown = 8.0 if new_world_fish else 11.0

		FishType.MovePattern.CHAOTIC:
			warning_text = "WILD ATTACK!"
			ability_cooldown = 7.0 if new_world_fish else 10.0
			special_dash_count = 0
			special_dash_hit = false

	_set_state(State.SPECIAL_WINDUP)


# ==================================================
# REGULAR ATTACK WINDUP
# ==================================================

func _windup() -> void:

	if not target:
		return

	sprite.flip_h = target.global_position.x > global_position.x

	match fish.pattern:

		FishType.MovePattern.SMOOTH:
			velocity = Vector2.ZERO
			move_and_slide()
			sprite.position.x = round(sin(state_time * 24.0))

		FishType.MovePattern.DARTY:
			velocity = Vector2.ZERO
			move_and_slide()
			sprite.position.x = round(sin(state_time * 65.0) * 2.0)

		FishType.MovePattern.SINK_RISE:
			var lined_up_y := lerpf(
				global_position.y,
				target.global_position.y,
				minf(state_time * 1.8, 0.7)
			)

			global_position.y = clampf(
				lined_up_y,
				swim_area.position.y,
				swim_area.end.y
			)

			sprite.position.x = round(sin(state_time * 42.0) * 1.5)

		FishType.MovePattern.CHAOTIC:
			# Keep the visual movement on the sprite only.
			sprite.position.x = round(sin(state_time * 55.0) * 3.0)

	if state_time >= windup_time:

		charge_dir = global_position.direction_to(
			target.global_position
		)

		_set_state(State.CHARGE)


# ==================================================
# REGULAR CHARGE ATTACK
# ==================================================

func _charge() -> void:

	velocity = charge_dir * charge_speed
	move_and_slide()

	for i in get_slide_collision_count():

		var hit := get_slide_collision(i).get_collider()

		if hit is Player:
			hit.take_damage()
			_finish_charge()
			return

	if state_time >= charge_duration:
		_finish_charge()


func _finish_charge() -> void:
	_set_state(State.REST)


# ==================================================
# SPECIAL ABILITY WINDUP
# ==================================================

func _special_windup() -> void:

	if not target:
		return

	sprite.flip_h = target.global_position.x > global_position.x

	velocity = Vector2.ZERO
	move_and_slide()

	sprite.position.x = round(sin(state_time * 30.0) * 1.5)

	var special_warning := SPECIAL_WINDUP_TIME

	if new_world_fish:
		special_warning *= 0.7

	if state_time < special_warning:
		return

	match fish.pattern:

		FishType.MovePattern.SMOOTH:
			guard_active = true
			guard_timer = 0.9
			_set_state(State.SPECIAL)

		FishType.MovePattern.DARTY:
			special_dash_count = 0
			_start_bass_special_dash()

		FishType.MovePattern.SINK_RISE:
			_start_shockwave()
			_set_state(State.REST)

		FishType.MovePattern.CHAOTIC:
			special_dash_count = 0
			_start_bass_special_dash()


# ==================================================
# SPECIAL ABILITIES
# ==================================================

func _special() -> void:

	match fish.pattern:

		FishType.MovePattern.SMOOTH:
			velocity = Vector2.ZERO

			if not guard_active:
				_set_state(State.REST)

		FishType.MovePattern.DARTY:
			_bass_special_dash()

		FishType.MovePattern.CHAOTIC:
			_bass_special_dash()

		FishType.MovePattern.SINK_RISE:
			velocity = Vector2.ZERO


# ==================================================
# BASS / CHAOTIC: DOUBLE DASH
# ==================================================

func _start_bass_special_dash() -> void:

	if not target:
		_set_state(State.REST)
		return

	charge_dir = global_position.direction_to(
		target.global_position
	)

	if fish.pattern == FishType.MovePattern.CHAOTIC:
		charge_dir = charge_dir.rotated(randf_range(-0.65, 0.65))

	special_dash_hit = false
	_set_state(State.SPECIAL)


func _bass_special_dash() -> void:

	var dash_speed := BASS_SPECIAL_DASH_SPEED

	if fish.pattern == FishType.MovePattern.CHAOTIC:
		dash_speed *= 1.15

	velocity = charge_dir * dash_speed
	move_and_slide()

	if not special_dash_hit:

		for i in get_slide_collision_count():

			var hit := get_slide_collision(i).get_collider()

			if hit is Player:
				hit.take_damage()
				special_dash_hit = true
				break

	if state_time >= BASS_SPECIAL_DASH_DURATION:

		special_dash_count += 1

		if special_dash_count < 2:
			_set_state(State.SPECIAL_PAUSE)
		else:
			special_dash_count = 0
			_set_state(State.REST)


# ==================================================
# PIKE: SHOCKWAVE
# ==================================================

func _start_shockwave() -> void:

	shockwave_active = true
	shockwave_radius = 5.0
	shockwave_previous_radius = 0.0
	shockwave_hit = false
	shockwave_duration = 0.65

	_shake_camera(1.0)

	queue_redraw()


func _update_shockwave(delta: float) -> void:

	shockwave_previous_radius = shockwave_radius
	shockwave_radius += PIKE_SHOCKWAVE_SPEED * delta
	shockwave_duration -= delta

	if target and not shockwave_hit:

		var distance := global_position.distance_to(
			target.global_position
		)

		var crossed_ring := (
			distance >= shockwave_previous_radius - 5.0
			and distance <= shockwave_radius + 5.0
		)

		if crossed_ring:
			target.take_damage()
			shockwave_hit = true

	if (
		shockwave_radius >= PIKE_SHOCKWAVE_MAX_RADIUS
		or shockwave_duration <= 0.0
	):

		shockwave_active = false
		shockwave_radius = 0.0

	queue_redraw()


# ==================================================
# CAMERA SHAKE
# ==================================================

func _shake_camera(strength: float = 1.0) -> void:
	if AccessibilityMenu.reduce_motion:  # the player turned off screen shake in the Esc menu
		return
		
	var camera := get_viewport().get_camera_2d()

	if camera == null:
		return

	if camera_shake_tween and camera_shake_tween.is_running():
		camera_shake_tween.kill()

	var original_offset := camera.offset

	camera_shake_tween = create_tween()
	camera_shake_tween.set_trans(Tween.TRANS_SINE)
	camera_shake_tween.set_ease(Tween.EASE_OUT)

	camera_shake_tween.tween_property(
		camera,
		"offset",
		original_offset + Vector2(strength, -strength * 0.7),
		0.045
	)

	camera_shake_tween.tween_property(
		camera,
		"offset",
		original_offset + Vector2(-strength, strength * 0.7),
		0.045
	)

	camera_shake_tween.tween_property(
		camera,
		"offset",
		original_offset,
		0.08
	)


# ==================================================
# STATE MANAGEMENT
# ==================================================

func _set_state(new_state: State) -> void:

	state = new_state
	state_time = 0.0

	sprite.position.x = 0

	if new_state == State.SWIM:

		attack_timer = attack_every * randf_range(0.9, 1.1)

		warning_text = ""

	queue_redraw()


# ==================================================
# PLAYER DAMAGE
# ==================================================

func take_hit(damage: int) -> void:

	if hp <= 0:
		return

	if guard_active:
		print("Carp blocked the attack!")
		return

	hp -= damage
	hurt_timer = 0.25

	# Begin a short retreat when health reaches 35% or lower.
	if (
		float(hp) / float(max_hp) <= retreat_health_percent
		and not retreating
		and retreat_cooldown <= 0.0
		and hp > 0
	):
		retreating = true
		_begin_retreat()

	queue_redraw()

	sprite.modulate = Color(1.0, 0.4, 0.4)

	await get_tree().create_timer(0.1).timeout

	if not is_instance_valid(self):
		return

	sprite.modulate = (
		Color.WHITE
		if fish.motion_frames or fish.sprite_texture
		else fish.tint
	)

	if hp <= 0:

		defeated.emit()

		create_tween().tween_property(
			self,
			"modulate:a",
			0.0,
			0.5
		)


# ==================================================
# VISUAL EFFECTS
# ==================================================

func _draw() -> void:

	draw_rect(
		Rect2(-13, -15, 26, 4),
		Color(0.15, 0.15, 0.25)
	)

	draw_rect(
		Rect2(-12, -14, 24.0 * float(hp) / float(max_hp), 2),
		Color(0.9, 0.3, 0.3)
	)

	if state == State.WINDUP or state == State.SPECIAL_WINDUP:

		var pulse := 1.0 + sin(anim_time * 18.0) * 0.15

		draw_circle(
			Vector2(0, -29),
			8.0 * pulse,
			Color(1.0, 0.25, 0.15, 0.35)
		)

		draw_circle(
			Vector2(0, -29),
			4.0 * pulse,
			Color(1.0, 0.75, 0.2)
		)

		var display_text := warning_text

		if display_text.is_empty():
			display_text = "CHARGE!"

		var font := ThemeDB.fallback_font
		var warning_pos := Vector2(-50, -40)

		draw_string_outline(
			font,
			warning_pos,
			display_text,
			HORIZONTAL_ALIGNMENT_CENTER,
			100,
			10,
			2,
			Color(0.05, 0.05, 0.12, 1.0)
		)

		draw_string(
			font,
			warning_pos,
			display_text,
			HORIZONTAL_ALIGNMENT_CENTER,
			100,
			10,
			Color(1.0, 0.85, 0.25)
		)

	# CARP: BUBBLE SHIELD.
	if guard_active:

		var bubble_pulse := sin(anim_time * 5.0) * 1.2
		var bubble_radius := 23.0 + bubble_pulse

		draw_circle(
			Vector2.ZERO,
			bubble_radius + 3.0,
			Color(0.25, 0.75, 1.0, 0.08)
		)

		draw_circle(
			Vector2.ZERO,
			bubble_radius,
			Color(0.25, 0.75, 1.0, 0.13)
		)

		draw_arc(
			Vector2.ZERO,
			bubble_radius,
			0.0,
			TAU,
			64,
			Color(0.35, 0.85, 1.0, 0.85),
			2.0
		)

		draw_arc(
			Vector2(-2, -2),
			bubble_radius - 3.0,
			-2.7,
			-0.7,
			32,
			Color(0.9, 1.0, 1.0, 0.75),
			1.5
		)

		draw_circle(
			Vector2(-12, -12),
			2.0,
			Color(1.0, 1.0, 1.0, 0.85)
		)

		draw_circle(
			Vector2(12, 8),
			1.3,
			Color(0.75, 0.95, 1.0, 0.8)
		)

	# BASS: ELECTRIC DOUBLE DASH.
	if fish.pattern == FishType.MovePattern.DARTY:

		if state == State.SPECIAL_WINDUP or state == State.SPECIAL or state == State.SPECIAL_PAUSE:

			var electric_pulse := 0.8 + sin(anim_time * 18.0) * 0.2

			draw_circle(
				Vector2.ZERO,
				21.0,
				Color(1.0, 0.85, 0.2, 0.08)
			)

			draw_arc(
				Vector2.ZERO,
				19.0,
				0.0,
				TAU,
				40,
				Color(1.0, 0.8, 0.15, 0.65),
				1.8
			)

			for i in range(4):

				var angle := float(i) * TAU / 4.0 + anim_time * 1.4

				var direction := Vector2(cos(angle), sin(angle))
				var start := direction * 12.0
				var middle := direction * 19.0

				middle += Vector2(
					sin(anim_time * 17.0 + float(i)) * 3.0,
					cos(anim_time * 14.0 + float(i)) * 3.0
				)

				var finish := direction * 26.0

				draw_line(
					start,
					middle,
					Color(1.0, 0.65, 0.05, 0.65 * electric_pulse),
					3.5
				)

				draw_line(
					middle,
					finish,
					Color(1.0, 0.95, 0.35, 0.95),
					2.0
				)

				draw_line(
					start,
					middle,
					Color(1.0, 1.0, 0.8, 0.95),
					1.0
				)

			for i in range(4):

				var spark_angle := float(i) * TAU / 4.0 - anim_time * 2.0

				var spark_position := Vector2(
					cos(spark_angle) * 26.0,
					sin(spark_angle) * 26.0
				)

				draw_circle(
					spark_position,
					1.5,
					Color(1.0, 1.0, 0.65, 0.9)
				)

	# PIKE: SHOCKWAVE RING.
	if shockwave_active:

		draw_arc(
			Vector2.ZERO,
			shockwave_radius,
			0.0,
			TAU,
			64,
			Color(0.3, 0.8, 1.0, 0.18),
			5.0
		)

		draw_arc(
			Vector2.ZERO,
			shockwave_radius,
			0.0,
			TAU,
			64,
			Color(0.55, 0.9, 1.0, 0.85),
			2.0
		)
