
class_name BossFish
extends FightFish
## Boss with three attacks: charge, bubble shots, and a close-range splash ring.

var enraged := false
var attack_kind := "charge"
var bubbles: Array[Dictionary] = []
var splash_active := false
var splash_radius := 0.0
var splash_hit := false
var warning_text := ""
var camera_shake_tween: Tween

const BUBBLE_SPEED := 105.0
const BUBBLE_RADIUS := 5.0
const SPLASH_MAX_RADIUS := 78.0
const SPLASH_SPEED := 190.0


func setup(fish_type: FishType, area: Rect2) -> void:
	# Initialize the inherited sprite because the script is assigned dynamically.
	sprite = get_node("Sprite2D") as Sprite2D

	super.setup(fish_type, area)

	max_hp = 15
	hp = max_hp
	attack_every = 2.5
	windup_time = 0.8
	charge_speed = 210.0

	sprite.scale *= 2.0

	var shape := RectangleShape2D.new()
	shape.size = Vector2(44, 18)
	$CollisionShape2D.shape = shape

	queue_redraw()


func _physics_process(delta: float) -> void:
	anim_time += delta
	sprite.position.y = round(sin(anim_time * 8.0))

	if hp <= 0:
		return

	var motion_texture := motion.sample(delta, state == State.CHARGE)

	if motion_texture and sprite.texture != motion_texture:
		sprite.texture = motion_texture

	if hurt_timer > 0.0:
		hurt_timer -= delta
		_update_bubbles(delta)
		return

	state_time += delta
	_update_bubbles(delta)

	match state:
		State.SWIM:
			if attack_timer <= delta and target:
				_choose_attack()

			_swim(delta)

		State.WINDUP:
			if attack_kind == "charge":
				_windup()
			else:
				sprite.flip_h = target.global_position.x > global_position.x
				sprite.position.x = round(sin(state_time * 60.0))

				if state_time >= windup_time:
					if attack_kind == "bubbles":
						_fire_bubbles()
					else:
						_start_splash()

		State.CHARGE:
			_charge()

		State.REST:
			if state_time >= 0.6:
				_set_state(State.SWIM)

	queue_redraw()


func _choose_attack() -> void:
	var distance := global_position.distance_to(target.global_position)

	if distance < 68.0:
		attack_kind = "splash"
	else:
		var roll := randi_range(0, 2)
		attack_kind = "charge" if roll == 0 else "bubbles"

	if attack_kind == "charge":
		warning_text = "CHARGE!"
	elif attack_kind == "bubbles":
		warning_text = "BUBBLES!"
	else:
		warning_text = "SPLASH! STAY BACK!"


func _fire_bubbles() -> void:
	var direction := global_position.direction_to(target.global_position)

	if direction == Vector2.ZERO:
		direction = Vector2.LEFT

	for angle in [-0.22, 0.0, 0.22]:
		var shot_dir := direction.rotated(angle)

		bubbles.append({
			"position": global_position + shot_dir * 24.0,
			"velocity": shot_dir * BUBBLE_SPEED,
			"life": 2.5
		})

	_set_state(State.REST)


func _start_splash() -> void:
	splash_active = true
	splash_radius = 12.0
	splash_hit = false

	# Start the earthquake effect when the splash attack begins.
	_shake_camera()

	_set_state(State.REST)


func _shake_camera() -> void:
	var camera := get_viewport().get_camera_2d()

	if camera == null:
		return

	# Stop any previous camera shake.
	if camera_shake_tween and camera_shake_tween.is_running():
		camera_shake_tween.kill()

	var original_offset := camera.offset

	# Create a new camera shake.
	camera_shake_tween = create_tween()
	camera_shake_tween.set_trans(Tween.TRANS_SINE)
	camera_shake_tween.set_ease(Tween.EASE_OUT)

	# Strong earthquake at the beginning.
	camera_shake_tween.tween_property(
		camera, "offset",
		original_offset + Vector2(9, -6), 0.045
	)

	camera_shake_tween.tween_property(
		camera, "offset",
		original_offset + Vector2(-9, 6), 0.045
	)

	camera_shake_tween.tween_property(
		camera, "offset",
		original_offset + Vector2(7, 4), 0.05
	)

	camera_shake_tween.tween_property(
		camera, "offset",
		original_offset + Vector2(-6, -4), 0.05
	)

	camera_shake_tween.tween_property(
		camera, "offset",
		original_offset + Vector2(4, 3), 0.06
	)

	camera_shake_tween.tween_property(
		camera, "offset",
		original_offset + Vector2(-3, -2), 0.06
	)

	# Slowly settle the camera back to normal.
	camera_shake_tween.tween_property(
		camera, "offset",
		original_offset, 0.1
	)


func _update_bubbles(delta: float) -> void:
	for i in range(bubbles.size() - 1, -1, -1):
		var bubble: Dictionary = bubbles[i]

		bubble.position += bubble.velocity * delta
		bubble.life -= delta

		if target and bubble.position.distance_to(target.global_position) <= BUBBLE_RADIUS + 9.0:
			target.take_damage()
			bubble.life = 0.0

		if bubble.life <= 0.0:
			bubbles.remove_at(i)
		else:
			bubbles[i] = bubble

	if splash_active:
		var old_radius := splash_radius
		splash_radius += SPLASH_SPEED * delta

		if target and not splash_hit:
			var distance := global_position.distance_to(target.global_position)

			if distance >= old_radius - 9.0 and distance <= splash_radius + 9.0:
				target.take_damage()
				splash_hit = true

		if splash_radius >= SPLASH_MAX_RADIUS:
			splash_active = false


func take_hit(damage: int) -> void:
	super.take_hit(damage)

	hurt_timer = 0.0

	# Boss enters its enraged phase below half health.
	if not enraged and hp * 2 <= max_hp:
		enraged = true

		attack_every *= 0.65
		windup_time *= 0.7
		charge_speed *= 1.2

		print("Boss enraged!")


func _draw() -> void:
	# Boss health bar.
	draw_rect(
		Rect2(-23, -29, 46, 6),
		Color(0.12, 0.10, 0.2)
	)

	draw_rect(
		Rect2(-22, -28, 44.0 * float(hp) / float(max_hp), 4),
		Color(0.9, 0.25, 0.3)
	)

	# Attack warning.
	if state == State.WINDUP:
		draw_rect(
			Rect2(-2, -44, 5, 11),
			Color(0.15, 0.15, 0.25)
		)

		draw_rect(
			Rect2(-1, -43, 3, 5),
			Color(1, 0.85, 0.2)
		)

		draw_rect(
			Rect2(-1, -36, 3, 2),
			Color(1, 0.85, 0.2)
		)

		draw_string(
			ThemeDB.fallback_font,
			Vector2(-30, -49),
			warning_text,
			HORIZONTAL_ALIGNMENT_CENTER,
			70,
			7,
			Color(1, 0.9, 0.35)
		)

	# Bubble projectiles.
	for bubble in bubbles:
		var local_pos: Vector2 = bubble.position - global_position

		draw_circle(
			local_pos,
			BUBBLE_RADIUS,
			Color(0.45, 0.85, 1.0, 0.9)
		)

		draw_arc(
			local_pos,
			BUBBLE_RADIUS,
			0.0,
			TAU,
			16,
			Color(0.85, 1.0, 1.0),
			1.0
		)

	# Expanding splash ring.
	if splash_active:
		draw_arc(
			Vector2.ZERO,
			splash_radius,
			0.0,
			TAU,
			48,
			Color(0.45, 0.85, 1.0, 0.85),
			3.0
		)
