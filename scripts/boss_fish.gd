class_name BossFish
extends FightFish
## Enhanced underwater boss with randomized close-range attacks.

var enraged := false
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

# Prevents the boss from repeating the same attack constantly.
var last_attack_kind := ""


func setup(fish_type: FishType, area: Rect2) -> void:

	sprite = get_node("Sprite2D") as Sprite2D

	super.setup(fish_type, area)

	# Slightly increased boss health.
	max_hp = 18
	hp = max_hp

	# Boss attack timing.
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

		# Keep the boss's swimming targets away from the edges.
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

		# Reset the destination timer after choosing a new destination.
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

	# Close range: all three attacks are possible.
	if distance < 68.0:

		possible_attacks = [
			"splash",
			"charge",
			"bubbles"
		]

	# Medium range: charge or bubble attacks.
	elif distance < 145.0:

		possible_attacks = [
			"charge",
			"bubbles",
			"bubbles"
		]

	# Long range: prioritize bubble attacks.
	else:

		possible_attacks = [
			"bubbles",
			"bubbles",
			"charge"
		]

	# Enraged boss has more unpredictable attacks.
	if enraged and distance < 100.0:
		possible_attacks.append("splash")
		possible_attacks.append("charge")
		possible_attacks.append("bubbles")

	# Avoid repeating the exact same attack whenever possible.
	var available_attacks := possible_attacks.duplicate()

	if available_attacks.size() > 1:
		available_attacks.erase(last_attack_kind)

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

	# Shorter warning when enraged.
	if enraged:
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

	# Wider five-bubble spread instead of three.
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

	# Enraged boss fires an additional wave.
	if enraged:

		for angle in [-0.4, 0.0, 0.4]:

			var shot_dir := direction.rotated(angle)

			bubbles.append({
				"position": global_position + shot_dir * 24.0,
				"velocity": shot_dir * BUBBLE_SPEED * 1.2,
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

	# Existing earthquake effect.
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
# CAMERA EARTHQUAKE
# --------------------------------------------------

func _shake_camera(strength: float = 11.0) -> void:

	if AccessibilityMenu.reduce_motion:  # the player turned off screen shake in the Esc menu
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
# BOSS HEALTH AND ENRAGED PHASE
# --------------------------------------------------

func take_hit(damage: int) -> void:

	super.take_hit(damage)

	hurt_timer = 0.0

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
	if state == State.WINDUP:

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

		draw_string_outline(
			font,
			warning_pos,
			warning_text_boss,
			HORIZONTAL_ALIGNMENT_CENTER,
			100,
			10,
			2,
			Color(0.05, 0.05, 0.12, 1.0)
		)

		draw_string(
			font,
			warning_pos,
			warning_text_boss,
			HORIZONTAL_ALIGNMENT_CENTER,
			100,
			10,
			Color(1.0, 0.85, 0.25)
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
