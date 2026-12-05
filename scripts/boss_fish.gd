
class_name BossFish
extends FightFish
## Enhanced underwater boss with multiple phases and randomized attacks.

var enraged := false

var evolved := false

var show_health_bar := true

var attack_kind := "charge"
var warning_text_boss := ""

var bubbles: Array[Dictionary] = []
var visual_particles: Array[Dictionary] = []

var splash_active := false
var splash_radius := 0.0
var splash_hit := false

var charge_trail_timer := 0.0
var camera_shake_tween_boss: Tween

const BUBBLE_SPEED := 105.0
const BUBBLE_RADIUS := 6.0

const SPLASH_MAX_RADIUS := 85.0
const SPLASH_SPEED := 210.0

const CHARGE_DURATION := 0.75

var last_attack_kind := ""

# --------------------------------------------------
# BOSS PHASES
# --------------------------------------------------

const FIRST_SHIELD_HP := 11
const SECOND_SHIELD_HP := 5
const EVOLUTION_HP := 2

const SHIELD_PHASE_DURATION := 12.0

var shield_phase_active := false
var shield_phase_index := 0
var shield_phase_timer := 0.0

# --------------------------------------------------
# MISSED CHARGE DAZE
# --------------------------------------------------

var charge_hit_player := false
var dazed_timer := 0.0

# --------------------------------------------------
# TSUNAMI
# --------------------------------------------------

var arena_bounds := Rect2()

var tsunami_active := false
var tsunami_windup_timer := 0.0
var tsunami_front_y := 0.0
var tsunami_speed := 155.0
var tsunami_hit_player := false

const TSUNAMI_WINDUP := 3.0
const TSUNAMI_SAFE_ZONE_HEIGHT := 76.0
const TSUNAMI_HIT_WIDTH := 24.0


func setup(fish_type: FishType, area: Rect2) -> void:

	sprite = get_node("Sprite2D") as Sprite2D

	super.setup(fish_type, area)

	max_hp = 18
	hp = max_hp

	attack_every = 2.2
	windup_time = 0.8
	charge_speed = 210.0
	attack_timer = attack_every + 1.0

	sprite.scale *= 2.0
	sprite.z_index = 1

	var shape := RectangleShape2D.new()
	shape.size = Vector2(44, 18)
	$CollisionShape2D.shape = shape

	queue_redraw()


# Called by fight_arena.gd after the arena boundaries are calculated.
func set_arena_bounds(bounds: Rect2) -> void:
	arena_bounds = bounds


# --------------------------------------------------
# MAIN UPDATE
# --------------------------------------------------

func _physics_process(delta: float) -> void:

	anim_time += delta
	style_time += delta

	sprite.position.y = round(sin(anim_time * 8.0))

	if hp <= 0:
		return

	var motion_texture := motion.sample(delta, state == State.CHARGE)

	if motion_texture and sprite.texture != motion_texture:
		sprite.texture = motion_texture

	_update_visual_effects(delta)
	_update_bubbles(delta)
	_update_tsunami(delta)

	# Dazed boss cannot move or attack.
	if dazed_timer > 0.0:
		dazed_timer -= delta
		velocity = Vector2.ZERO
		queue_redraw()
		return

	# Shield phases still allow the boss to attack.
	if shield_phase_active:
		shield_phase_timer -= delta

		if shield_phase_timer <= 0.0:
			_finish_shield_phase()

	if hurt_timer > 0.0:
		hurt_timer -= delta
		queue_redraw()
		return

	state_time += delta

	match state:

		State.SWIM:
			_swim(delta)

		State.WINDUP:

			if attack_kind == "charge":
				_windup()

			else:

				if target:
					sprite.flip_h = target.global_position.x > global_position.x

				sprite.position.x = round(sin(state_time * 65.0) * 2.0)

				if state_time >= windup_time:

					if attack_kind == "bubbles":
						_fire_bubbles()

					elif attack_kind == "splash":
						_start_splash()

					elif attack_kind == "tsunami":
						_start_tsunami()

		State.CHARGE:
			_charge()

		State.REST:

			velocity = Vector2.ZERO

			if state_time >= 0.6:
				_set_state(State.SWIM)

	queue_redraw()


# --------------------------------------------------
# BOSS SWIMMING
# --------------------------------------------------

func _swim(delta: float) -> void:

	swim_timer -= delta

	if swim_timer <= 0.0 or position.distance_to(swim_target) < 4.0:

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

	sprite.flip_h = dir.x > 0

	velocity = dir * swim_speed * swim_speed_scale
	move_and_slide()

	attack_timer -= delta

	if attack_timer <= 0.0 and target:

		_choose_attack()
		_set_state(State.WINDUP)


# --------------------------------------------------
# ATTACK SELECTION
# --------------------------------------------------

func _choose_attack() -> void:

	var distance := global_position.distance_to(
		target.global_position
	)

	var possible_attacks: Array[String] = []

	if distance < 68.0:

		possible_attacks = [
			"splash",
			"charge",
			"bubbles"
		]

	elif distance < 145.0:

		possible_attacks = [
			"charge",
			"bubbles",
			"bubbles"
		]

	else:

		possible_attacks = [
			"bubbles",
			"bubbles",
			"charge"
		]

	if enraged and distance < 100.0:
		possible_attacks.append("splash")
		possible_attacks.append("charge")
		possible_attacks.append("bubbles")

	# During shield phases, increase attack variety and frequency.
	if shield_phase_active:
		possible_attacks.append("bubbles")
		possible_attacks.append("bubbles")

		if shield_phase_index >= 2:
			possible_attacks.append("splash")
			possible_attacks.append("charge")

	# The evolved boss can occasionally use the tsunami.
	if evolved and not tsunami_active and tsunami_windup_timer <= 0.0:
		possible_attacks.append("tsunami")
		possible_attacks.append("tsunami")

	var available_attacks := possible_attacks.duplicate()

	if available_attacks.size() > 1:
		available_attacks.erase(last_attack_kind)

	if available_attacks.is_empty():
		available_attacks = possible_attacks

	attack_kind = available_attacks[
		randi_range(0, available_attacks.size() - 1)
	]

	last_attack_kind = attack_kind

	match attack_kind:

		"charge":
			warning_text_boss = "CHARGE!"

		"bubbles":
			warning_text_boss = "BUBBLE BARRAGE!"

		"splash":
			warning_text_boss = "MEGA SPLASH!"

		"tsunami":
			warning_text_boss = "TSUNAMI!"

	charge_hit_player = false

	if shield_phase_active:
		windup_time = 0.55 if shield_phase_index == 1 else 0.35
	elif evolved:
		windup_time = 0.35
	elif enraged:
		windup_time = 0.4
	else:
		windup_time = 0.8


# --------------------------------------------------
# CHARGE ATTACK
# --------------------------------------------------

func _charge() -> void:

	charge_trail_timer -= get_physics_process_delta_time()

	if charge_trail_timer <= 0.0:

		charge_trail_timer = 0.035

		var behind := -charge_dir

		_spawn_burst(
			global_position + behind * 15.0,
			2,
			Color(0.35, 0.8, 1.0),
			15.0,
			55.0,
			2.0,
			5.0
		)

	velocity = charge_dir * charge_speed
	move_and_slide()

	for i in get_slide_collision_count():

		var hit := get_slide_collision(i).get_collider()

		if hit is Player:
			charge_hit_player = true
			hit.take_damage()

			_finish_charge()
			return

	if state_time >= CHARGE_DURATION:
		_finish_charge()


func _finish_charge() -> void:

	_spawn_burst(
		global_position,
		22,
		Color(0.35, 0.8, 1.0),
		35.0,
		150.0,
		2.0,
		7.0
	)

	_spawn_burst(
		global_position,
		12,
		Color(0.9, 1.0, 1.0),
		20.0,
		90.0,
		2.0,
		4.0
	)

	velocity = Vector2.ZERO

	if not charge_hit_player:

		# A missed charge leaves the boss open for two seconds.
		dazed_timer = 2.0

		_spawn_burst(
			global_position,
			18,
			Color(1.0, 0.9, 0.35),
			15.0,
			65.0,
			2.0,
			5.0
		)

		print("Boss missed its charge and is dazed!")

	_set_state(State.REST)


# --------------------------------------------------
# BUBBLE ATTACK
# --------------------------------------------------

func _fire_bubbles() -> void:

	var direction := global_position.direction_to(
		target.global_position
	)

	if direction == Vector2.ZERO:
		direction = Vector2.LEFT

	_spawn_burst(
		global_position,
		20,
		Color(0.4, 0.85, 1.0),
		15.0,
		65.0,
		2.0,
		5.0
	)

	var spread_angles := [
		-0.55,
		-0.27,
		0.0,
		0.27,
		0.55
	]

	for angle in spread_angles:

		var shot_dir := direction.rotated(angle)

		bubbles.append({
			"position": global_position + shot_dir * 24.0,
			"velocity": shot_dir * BUBBLE_SPEED,
			"life": 3.0,
			"trail_timer": 0.0,
			"size": randf_range(5.0, 8.0)
		})

	if enraged or shield_phase_active or evolved:

		for angle in [-0.4, 0.0, 0.4]:

			var shot_dir := direction.rotated(angle)

			bubbles.append({
				"position": global_position + shot_dir * 24.0,
				"velocity": shot_dir * BUBBLE_SPEED * 1.2,
				"life": 3.0,
				"trail_timer": 0.0,
				"size": randf_range(6.0, 9.0)
			})

	# Second shield phase and evolved form fire an extra spread.
	if shield_phase_index >= 2 or evolved:

		for angle in [-0.65, 0.0, 0.65]:

			var shot_dir := direction.rotated(angle)

			bubbles.append({
				"position": global_position + shot_dir * 24.0,
				"velocity": shot_dir * BUBBLE_SPEED * 1.35,
				"life": 3.0,
				"trail_timer": 0.0,
				"size": randf_range(6.0, 9.0)
			})

	_set_state(State.REST)


func _update_bubbles(delta: float) -> void:

	for i in range(bubbles.size() - 1, -1, -1):

		var bubble: Dictionary = bubbles[i]

		bubble["position"] += bubble["velocity"] * delta
		bubble["life"] -= delta
		bubble["trail_timer"] -= delta

		if bubble["trail_timer"] <= 0.0:

			bubble["trail_timer"] = 0.055

			_spawn_particle(
				bubble["position"],
				Vector2(
					randf_range(-12.0, 12.0),
					randf_range(-12.0, 12.0)
				),
				Color(0.65, 0.9, 1.0),
				0.3,
				2.0
			)

		if target and bubble["position"].distance_to(
			target.global_position
		) <= bubble["size"] + 9.0:

			target.take_damage()

			_spawn_burst(
				bubble["position"],
				15,
				Color(0.4, 0.85, 1.0),
				30.0,
				100.0,
				2.0,
				5.0
			)

			bubble["life"] = 0.0

		if bubble["life"] <= 0.0:
			bubbles.remove_at(i)
		else:
			bubbles[i] = bubble


# --------------------------------------------------
# SPLASH ATTACK
# --------------------------------------------------

func _start_splash() -> void:

	splash_active = true
	splash_radius = 8.0
	splash_hit = false

	_spawn_burst(
		global_position,
		45,
		Color(0.25, 0.7, 1.0),
		35.0,
		190.0,
		3.0,
		8.0
	)

	_spawn_burst(
		global_position,
		25,
		Color(0.85, 1.0, 1.0),
		25.0,
		140.0,
		2.0,
		5.0
	)

	_shake_camera(11.0)

	_set_state(State.REST)


func _update_splash(delta: float) -> void:

	if not splash_active:
		return

	var old_radius := splash_radius

	splash_radius += SPLASH_SPEED * delta

	if target and not splash_hit:

		var distance := global_position.distance_to(
			target.global_position
		)

		if (
			distance >= old_radius - 10.0
			and distance <= splash_radius + 10.0
		):

			target.take_damage()
			splash_hit = true

			_spawn_burst(
				target.global_position,
				20,
				Color(0.5, 0.9, 1.0),
				25.0,
				100.0,
				2.0,
				6.0
			)

	if splash_radius >= SPLASH_MAX_RADIUS:
		splash_active = false


# --------------------------------------------------
# SHIELD PHASES
# --------------------------------------------------

func _start_shield_phase(phase_number: int) -> void:

	shield_phase_active = true
	shield_phase_index = phase_number
	shield_phase_timer = SHIELD_PHASE_DURATION

	velocity = Vector2.ZERO
	bubbles.clear()
	splash_active = false

	# Make the boss attack more frequently during the survival challenge.
	if phase_number == 1:
		attack_every = 0.95
	else:
		attack_every = 0.65

	attack_timer = 0.5
	windup_time = 0.4

	_set_state(State.REST)

	_spawn_burst(
		global_position,
		45,
		Color(0.25, 0.8, 1.0),
		25.0,
		115.0,
		3.0,
		7.0
	)

	_shake_camera(8.0)

	print("Boss shield phase ", phase_number, " started!")


func _finish_shield_phase() -> void:

	shield_phase_active = false

	# The second shield ending immediately triggers the final evolution.
	if shield_phase_index >= 2 and not evolved:
		_start_evolution()
		return

	attack_every = 1.5 if evolved else 2.2
	attack_timer = 0.6

	_set_state(State.REST)

	_spawn_burst(
		global_position,
		55,
		Color(0.4, 0.9, 1.0),
		35.0,
		160.0,
		3.0,
		8.0
	)

	_shake_camera(9.0)

	print("Boss shield phase completed!")


# --------------------------------------------------
# EVOLUTION AND HEALTH LOCKING
# --------------------------------------------------

func take_hit(damage: int) -> void:

	if damage <= 0:
		return

	# The boss cannot take damage while its shield is active.
	if shield_phase_active:
		return

	var next_hp := hp - damage

	# First shield phase: lock at approximately 60%.
	if shield_phase_index == 0 and next_hp <= FIRST_SHIELD_HP:

		var damage_to_threshold := hp - FIRST_SHIELD_HP

		if damage_to_threshold > 0:
			super.take_hit(damage_to_threshold)

		hurt_timer = 0.0
		_start_shield_phase(1)
		return

	# Second shield phase: lock at approximately 30%.
	if shield_phase_index == 1 and next_hp <= SECOND_SHIELD_HP:

		var damage_to_threshold := hp - SECOND_SHIELD_HP

		if damage_to_threshold > 0:
			super.take_hit(damage_to_threshold)

		hurt_timer = 0.0
		_start_shield_phase(2)
		return

	# Evolution begins at approximately 10% as a fallback.
	if not evolved and next_hp <= EVOLUTION_HP:

		var damage_to_threshold := hp - EVOLUTION_HP

		if damage_to_threshold > 0:
			super.take_hit(damage_to_threshold)

		hurt_timer = 0.0
		_start_evolution()
		return

	super.take_hit(damage)
	hurt_timer = 0.0

	# Keep the existing enraged transition at 50%.
	if not enraged and hp * 2 <= max_hp:

		enraged = true

		attack_every *= 0.65
		windup_time = 0.4
		charge_speed *= 1.2

		_spawn_burst(
			global_position,
			40,
			Color(1.0, 0.15, 0.2),
			30.0,
			130.0,
			3.0,
			7.0
		)

		_shake_camera(7.0)

		print("BOSS ENRAGED!")


func _start_evolution() -> void:

	if evolved:
		return

	evolved = true
	enraged = true

	# Make the boss darker purple.
	sprite.modulate = Color(0.48, 0.25, 0.55)

	# Increase attack speed and aggression.
	attack_every = 1.15
	windup_time = 0.35
	charge_speed = 285.0

	# Give the boss a moment before its first evolved attack.
	attack_timer = 1.0

	# Clear any remaining shield effects.
	shield_phase_active = false
	bubbles.clear()
	splash_active = false

	_set_state(State.REST)

	# Dramatic evolution effect.
	_spawn_burst(
		global_position,
		75,
		Color(1.0, 0.08, 0.12),
		35.0,
		175.0,
		3.0,
		9.0
	)

	_spawn_burst(
		global_position,
		55,
		Color(0.55, 0.15, 0.8),
		25.0,
		140.0,
		3.0,
		8.0
	)

	_shake_camera(13.0)

	print("BOSS EVOLVED! TSUNAMI UNLOCKED!")


# --------------------------------------------------
# TSUNAMI ATTACK
# --------------------------------------------------

func _get_tsunami_safe_zone() -> Rect2:
	# A wide, clearly marked strip along the bottom of the arena.
	# The inset keeps the outline visible inside the arena walls.
	var zone_margin := 8.0
	var zone_height := minf(TSUNAMI_SAFE_ZONE_HEIGHT, arena_bounds.size.y * 0.28)

	return Rect2(
		Vector2(
			arena_bounds.position.x + zone_margin,
			arena_bounds.end.y - zone_height
		),
		Vector2(
			maxf(arena_bounds.size.x - zone_margin * 2.0, 1.0),
			zone_height
		)
	)


func _start_tsunami() -> void:

	if arena_bounds.size == Vector2.ZERO:
		_set_state(State.REST)
		return

	tsunami_active = true
	tsunami_windup_timer = TSUNAMI_WINDUP
	tsunami_front_y = arena_bounds.position.y
	tsunami_hit_player = false

	warning_text_boss = "GET TO THE SAFE ZONE!"

	_spawn_burst(
		global_position,
		35,
		Color(1.0, 0.15, 0.2),
		20.0,
		95.0,
		3.0,
		7.0
	)

	_shake_camera(8.0)

	_set_state(State.REST)


func _update_tsunami(delta: float) -> void:

	if not tsunami_active:
		return

	# Keep the safe zone visible for the full warning countdown.
	if tsunami_windup_timer > 0.0:

		tsunami_windup_timer -= delta

		if tsunami_windup_timer <= 0.0:
			tsunami_front_y = arena_bounds.position.y
			warning_text_boss = "TSUNAMI!"

		queue_redraw()
		return

	var safe_zone := _get_tsunami_safe_zone()
	var safe_zone_top := safe_zone.position.y
	var previous_front := tsunami_front_y

	# The wave stops at the top edge of the safe zone.
	tsunami_front_y = minf(
		tsunami_front_y + tsunami_speed * delta,
		safe_zone_top
	)

	# Damage only players caught by the wave outside the marked safe zone.
	if target and not tsunami_hit_player:

		var player_position := target.global_position
		var player_is_safe := safe_zone.has_point(player_position)

		var wave_reached_player := (
			player_position.y >= previous_front - TSUNAMI_HIT_WIDTH
			and player_position.y <= tsunami_front_y + TSUNAMI_HIT_WIDTH
		)

		if wave_reached_player and not player_is_safe:

			target.take_damage()
			tsunami_hit_player = true

			_spawn_burst(
				player_position,
				30,
				Color(0.35, 0.8, 1.0),
				35.0,
				125.0,
				3.0,
				8.0
			)

			_shake_camera(8.0)

	# Once the wave reaches the safe zone, the player is protected there.
	if tsunami_front_y >= safe_zone_top:
		tsunami_active = false
		warning_text_boss = ""

		_spawn_burst(
			Vector2(
				arena_bounds.get_center().x,
				safe_zone_top
			),
			35,
			Color(0.4, 0.85, 1.0),
			25.0,
			100.0,
			3.0,
			7.0
		)

		# Brief recovery opening after the tsunami.
		attack_timer = 1.5
		_set_state(State.REST)

	queue_redraw()


# --------------------------------------------------
# CAMERA EARTHQUAKE
# --------------------------------------------------

func _shake_camera(strength: float = 11.0) -> void:

	if AccessibilityMenu.reduce_motion:
		return

	var camera := get_viewport().get_camera_2d()

	if camera == null:
		return

	if camera_shake_tween_boss and camera_shake_tween_boss.is_running():
		camera_shake_tween_boss.kill()

	var original_offset := camera.offset

	camera_shake_tween_boss = create_tween()
	camera_shake_tween_boss.set_trans(Tween.TRANS_SINE)
	camera_shake_tween_boss.set_ease(Tween.EASE_OUT)

	camera_shake_tween_boss.tween_property(
		camera,
		"offset",
		original_offset + Vector2(strength, -strength * 0.7),
		0.045
	)

	camera_shake_tween_boss.tween_property(
		camera,
		"offset",
		original_offset + Vector2(-strength, strength * 0.7),
		0.045
	)

	camera_shake_tween_boss.tween_property(
		camera,
		"offset",
		original_offset + Vector2(strength * 0.7, strength * 0.4),
		0.05
	)

	camera_shake_tween_boss.tween_property(
		camera,
		"offset",
		original_offset + Vector2(-strength * 0.6, -strength * 0.4),
		0.05
	)

	camera_shake_tween_boss.tween_property(
		camera,
		"offset",
		original_offset + Vector2(strength * 0.35, strength * 0.25),
		0.06
	)

	camera_shake_tween_boss.tween_property(
		camera,
		"offset",
		original_offset,
		0.12
	)


# --------------------------------------------------
# WATER PARTICLE SYSTEM
# --------------------------------------------------

func _spawn_particle(
	pos: Vector2,
	vel: Vector2,
	color: Color,
	lifetime: float,
	size: float
) -> void:

	visual_particles.append({
		"position": pos,
		"velocity": vel,
		"color": color,
		"life": lifetime,
		"max_life": lifetime,
		"size": size
	})


func _spawn_burst(
	pos: Vector2,
	count: int,
	color: Color,
	min_speed: float,
	max_speed: float,
	min_size: float,
	max_size: float
) -> void:

	for i in range(count):

		var direction := Vector2.from_angle(
			randf_range(0.0, TAU)
		)

		var speed := randf_range(min_speed, max_speed)

		_spawn_particle(
			pos,
			direction * speed,
			color,
			randf_range(0.3, 0.8),
			randf_range(min_size, max_size)
		)


func _update_visual_effects(delta: float) -> void:

	for i in range(visual_particles.size() - 1, -1, -1):

		var particle: Dictionary = visual_particles[i]

		particle["position"] += particle["velocity"] * delta
		particle["velocity"] *= 0.96
		particle["life"] -= delta

		if particle["life"] <= 0.0:
			visual_particles.remove_at(i)
		else:
			visual_particles[i] = particle

	_update_splash(delta)


# --------------------------------------------------
# DRAWING ALL BOSS EFFECTS
# --------------------------------------------------

func _draw() -> void:

	# ENRAGED AURA.
	if enraged:

		var pulse := 1.0 + sin(anim_time * 12.0) * 0.08

		draw_arc(
			Vector2.ZERO,
			27.0 * pulse,
			0.0,
			TAU,
			48,
			Color(1.0, 0.12, 0.18, 0.7),
			3.0
		)

		draw_arc(
			Vector2.ZERO,
			33.0 * pulse,
			0.0,
			TAU,
			48,
			Color(1.0, 0.3, 0.25, 0.35),
			2.0
		)

	# EVOLVED RED EYES.
	if evolved:

		var eye_pulse := 1.0 + sin(anim_time * 15.0) * 0.25

		var eye_y := -5.0
		var eye_x := -13.0 if sprite.flip_h else 13.0

		for side in [-1.0, 1.0]:

			var eye_position := Vector2(
				eye_x,
				eye_y + side * 5.0
			)

			draw_circle(
				eye_position,
				5.5 * eye_pulse,
				Color(1.0, 0.0, 0.05, 0.25)
			)

			draw_circle(
				eye_position,
				2.5,
				Color(1.0, 0.05, 0.08)
			)

			draw_circle(
				eye_position,
				1.0,
				Color(1.0, 0.85, 0.8)
			)

	# SHIELD BUBBLE.
	if shield_phase_active:

		var bubble_pulse := sin(anim_time * 5.0) * 2.4
		var bubble_radius := 46.0 + bubble_pulse

		draw_circle(
			Vector2.ZERO,
			bubble_radius + 6.0,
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
			4.0
		)

		draw_arc(
			Vector2(-4, -4),
			bubble_radius - 6.0,
			-2.7,
			-0.7,
			32,
			Color(0.9, 1.0, 1.0, 0.75),
			3.0
		)

		draw_circle(
			Vector2(-24, -24),
			4.0,
			Color(1.0, 1.0, 1.0, 0.85)
		)

		draw_circle(
			Vector2(24, 16),
			2.6,
			Color(0.75, 0.95, 1.0, 0.8)
		)

		var shield_label := "SHIELD PHASE " + str(shield_phase_index)

		draw_string(
			ThemeDB.fallback_font,
			Vector2(-45, -65),
			shield_label,
			HORIZONTAL_ALIGNMENT_CENTER,
			90,
			9,
			Color(0.65, 0.95, 1.0)
		)

	# BOSS HEALTH BAR.
	if show_health_bar:
		draw_rect(
			Rect2(-25, -37, 50, 7),
			Color(0.08, 0.05, 0.15)
		)
		draw_rect(
			Rect2(-24, -36, 48.0 * float(hp) / float(max_hp), 5),
			Color(1.0, 0.2, 0.25) if enraged else Color(0.3, 0.85, 1.0)
		)

	# ATTACK WARNING.
	if state == State.WINDUP or tsunami_active:

		var pulse := 1.0 + sin(anim_time * 18.0) * 0.15

		draw_circle(
			Vector2(0, -48),
			8.0 * pulse,
			Color(1.0, 0.25, 0.15, 0.35)
		)

		draw_circle(
			Vector2(0, -48),
			4.0 * pulse,
			Color(1.0, 0.75, 0.2)
		)

		var font := ThemeDB.fallback_font
		var warning_pos := Vector2(-50, -59)

		var warning := ("GET TO SAFE ZONE!" if tsunami_windup_timer > 0.0 else "TSUNAMI!") if tsunami_active else warning_text_boss

		draw_string_outline(
			font,
			warning_pos,
			warning,
			HORIZONTAL_ALIGNMENT_CENTER,
			100,
			10,
			2,
			Color(0.05, 0.05, 0.12, 1.0)
		)

		draw_string(
			font,
			warning_pos,
			warning,
			HORIZONTAL_ALIGNMENT_CENTER,
			100,
			10,
			Color(1.0, 0.3, 0.25) if evolved else Color(1.0, 0.85, 0.25)
		)

	# TSUNAMI SAFE ZONE AND WAVE.
	if tsunami_active and arena_bounds.size != Vector2.ZERO:

		var arena_start := to_local(arena_bounds.position)
		var arena_end := to_local(arena_bounds.end)
		var safe_zone_global := _get_tsunami_safe_zone()
		var safe_zone_local := Rect2(
			to_local(safe_zone_global.position),
			safe_zone_global.size
		)

		var left := arena_start.x
		var right := arena_end.x
		var safe_zone_pulse := 0.5 + sin(anim_time * 8.0) * 0.15

		# Filled turquoise area makes the safe zone impossible to miss.
		draw_rect(
			safe_zone_local,
			Color(0.1, 0.95, 0.65, 0.22 + safe_zone_pulse * 0.12)
		)

		# Bright top, bottom, and side borders.
		draw_rect(
			safe_zone_local,
			Color(0.35, 1.0, 0.78, 0.95),
			false,
			4.0
		)

		draw_line(
			safe_zone_local.position,
			safe_zone_local.position + Vector2(safe_zone_local.size.x, 0.0),
			Color(0.85, 1.0, 0.9, 1.0),
			5.0
		)

		# Instructions stay visible while the player moves into the zone.
		var safe_label := "SAFE ZONE - GET HERE!"
		draw_string_outline(
			ThemeDB.fallback_font,
			Vector2(
				safe_zone_local.position.x,
				safe_zone_local.position.y + safe_zone_local.size.y * 0.58
			),
			safe_label,
			HORIZONTAL_ALIGNMENT_CENTER,
			safe_zone_local.size.x,
			13,
			3,
			Color(0.02, 0.12, 0.1, 1.0)
		)
		draw_string(
			ThemeDB.fallback_font,
			Vector2(
				safe_zone_local.position.x,
				safe_zone_local.position.y + safe_zone_local.size.y * 0.58
			),
			safe_label,
			HORIZONTAL_ALIGNMENT_CENTER,
			safe_zone_local.size.x,
			13,
			Color(0.85, 1.0, 0.92, 1.0)
		)

		# During the three-second warning, show the safe zone but hold the wave.
		if tsunami_windup_timer <= 0.0:

			var wave_y := to_local(Vector2(0.0, tsunami_front_y)).y
			var wave_color := Color(0.12, 0.55, 0.95, 0.75)

			draw_rect(
				Rect2(
					left,
					wave_y - 22.0,
					right - left,
					44.0
				),
				wave_color
			)

			draw_line(
				Vector2(left, wave_y),
				Vector2(right, wave_y),
				Color(0.75, 0.95, 1.0, 0.95),
				6.0
			)

			for x in range(int(left), int(right), 24):

				var foam_y := wave_y + sin(float(x) * 0.06 + anim_time * 8.0) * 7.0

				draw_circle(
					Vector2(float(x), foam_y),
					5.0,
					Color(0.85, 1.0, 1.0, 0.85)
				)

	# MISSED-CHARGE DAZE EFFECT.
	if dazed_timer > 0.0:

		var daze_pulse := sin(anim_time * 14.0) * 3.0

		for i in range(3):

			var swirl_center := Vector2(
				-17.0 + float(i) * 17.0,
				-34.0 + daze_pulse
			)

			draw_arc(
				swirl_center,
				5.0 + float(i),
				anim_time * 5.0,
				anim_time * 5.0 + PI * 1.5,
				24,
				Color(1.0, 0.9, 0.35),
				2.0
			)

		draw_string(
			ThemeDB.fallback_font,
			Vector2(-25, -47),
			"DAZED!",
			HORIZONTAL_ALIGNMENT_CENTER,
			50,
			9,
			Color(1.0, 0.9, 0.35)
		)

	# THREE EXPANDING SPLASH RINGS.
	if splash_active:

		for i in range(3):

			var ring_radius := maxf(
				splash_radius - float(i) * 17.0,
				2.0
			)

			var alpha := 1.0 - float(i) * 0.22

			draw_arc(
				Vector2.ZERO,
				ring_radius,
				0.0,
				TAU,
				64,
				Color(0.3, 0.8, 1.0, alpha),
				4.0 - float(i)
			)

	# BUBBLE PROJECTILES.
	for bubble in bubbles:

		var local_pos: Vector2 = bubble["position"] - global_position
		var size: float = bubble["size"]

		draw_circle(
			local_pos,
			size + 4.0,
			Color(0.25, 0.75, 1.0, 0.2)
		)

		draw_circle(
			local_pos,
			size,
			Color(0.35, 0.8, 1.0, 0.85)
		)

		draw_circle(
			local_pos + Vector2(-size * 0.3, -size * 0.3),
			size * 0.28,
			Color(1.0, 1.0, 1.0, 0.9)
		)

		draw_arc(
			local_pos,
			size,
			0.0,
			TAU,
			24,
			Color(0.85, 1.0, 1.0),
			1.5
		)

	# WATER PARTICLES.
	for particle in visual_particles:

		var local_pos: Vector2 = particle["position"] - global_position
		var life: float = particle["life"]
		var max_life: float = particle["max_life"]

		var alpha := clampf(life / max_life, 0.0, 1.0)

		var particle_color: Color = particle["color"]
		particle_color.a *= alpha

		var particle_size: float = particle["size"] * alpha

		draw_circle(
			local_pos,
			particle_size,
			particle_color
		)

	# CHARGE GLOW.
	if state == State.CHARGE:

		draw_circle(
			Vector2.ZERO,
			25.0,
			Color(0.2, 0.75, 1.0, 0.16)
		)
