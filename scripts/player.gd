class_name Player
extends CharacterBody2D

# how fast the player walks, tweak this later for game feel
@export var speed: float = 120.0

# dodge and attack are off by default so they only work in the fight arena
@export var dodge_enabled: bool = false
@export var dodge_speed: float = 360.0
@export var dodge_time: float = 0.15
@export var dodge_cooldown: float = 0.5
@export var attack_enabled: bool = false
@export var attack_damage: int = 1
@export var attack_cooldown: float = 0.3

# after getting hit you cant be hit again for a bit, so two fish attacks in a row dont eat 2 hearts
@export var hit_grace_time: float = 0.6
var grace_timer: float = 0.0

# tiny freeze when a hit lands so it feels like it connected
@export var hitstop_on_hit: float = 0.05
@export var hitstop_on_hurt: float = 0.08

# remember a dodge press for a moment so pressing a bit early still works
@export var dodge_buffer_time: float = 0.12
var dodge_buffer: float = 0.0

# joseph can use hits_taken for the no hit bonus
signal got_hit(total_hits: int)
var hits_taken: int = 0

# turned off while fishing so the player cant walk away mid cast
var can_move: bool = true

# walk animation: sheet rows are down, up, side (left is side flipped)
# columns are idle, step a, step b, played as idle, a, idle, b
const WALK_SEQUENCE := [0, 1, 0, 2]
@export var walk_fps: float = 8.0
@onready var sprite: Sprite2D = $Sprite2D
var facing_row: int = 0
var anim_time: float = 0.0

# fish attacks should check this and do nothing when its true
var is_invincible: bool = false

var is_dodging: bool = false
var dodge_dir: Vector2 = Vector2.RIGHT
var dodge_timer: float = 0.0
var cooldown_timer: float = 0.0
var attack_timer: float = 0.0
# last direction we walked in, dodge and attack go this way
var facing: Vector2 = Vector2.RIGHT

@onready var attack_hitbox: Area2D = $AttackHitbox
@onready var fishing_sprite: AnimatedSprite2D = $FishingSprite
@onready var combat_sprite: AnimatedSprite2D = $CombatSprite
@onready var sfx_attack: AudioStreamPlayer = $SFXAttack
@onready var sfx_dash: AudioStreamPlayer = $SFXDash
@onready var sfx_hurt: AudioStreamPlayer = $SFXHurt

var fishing_direction: String


func cast_fishing_rod(direction: Vector2) -> void:
	if direction != Vector2.ZERO:
		facing = direction
		_update_animation(direction, 0.0)
		_update_animation(Vector2.ZERO, 0.0)
	fishing_direction = ["front", "back", "side"][facing_row]
	fishing_sprite.flip_h = facing_row == 2 and sprite.flip_h
	# Place the sprite around the character center, excluding the extra rod space.
	fishing_sprite.position = Vector2(0, -1)
	if facing_row == 2:
		fishing_sprite.position.x = -6 if fishing_sprite.flip_h else 6
	sprite.hide()
	fishing_sprite.show()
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

func _physics_process(delta: float) -> void:
	cooldown_timer = maxf(cooldown_timer - delta, 0.0)
	attack_timer = maxf(attack_timer - delta, 0.0)
	dodge_buffer = maxf(dodge_buffer - delta, 0.0)
	# catch the press up here, before the early returns, so presses during a dodge arent lost
	if dodge_enabled and Input.is_action_just_pressed("dodge"):
		dodge_buffer = dodge_buffer_time
	if grace_timer > 0.0:
		grace_timer -= delta
		# short red flash first so you notice the hit, then blink till grace is over
		var flashing := grace_timer > hit_grace_time - 0.15
		modulate = Color(1, 0.3, 0.3) if flashing else Color.WHITE
		if not flashing and int(grace_timer * 15) % 2 == 0:
			modulate.a = 0.3
		if grace_timer <= 0.0:
			modulate = Color.WHITE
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
	# get_vector gives a direction from the 4 actions, already normalized so diagonals aren't faster
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if input_dir != Vector2.ZERO:
		facing = input_dir
	# keep the hitbox in front of the player
	attack_hitbox.position = facing * 20.0
	if dodge_enabled and dodge_buffer > 0.0 and cooldown_timer <= 0.0:
		dodge_buffer = 0.0
		# if the press wasnt this frame, the buffer saved it
		if not Input.is_action_just_pressed("dodge"):
			print("buffered dodge, press came early but still counted")
		_start_dodge()
		return
	if attack_enabled and Input.is_action_just_pressed("action") and attack_timer <= 0.0:
		_attack()
	velocity = input_dir * speed
	# move_and_slide moves the body and stops/slides it along walls
	move_and_slide()
	_update_animation(input_dir, delta)

func _update_animation(dir: Vector2, delta: float) -> void:
	if dir == Vector2.ZERO:
		anim_time = 0.0
		sprite.frame = facing_row * 3
		sprite.offset.y = 0
		return
	# pick the facing from whichever axis is stronger
	if absf(dir.x) > absf(dir.y):
		facing_row = 2
		sprite.flip_h = dir.x < 0
	else:
		facing_row = 0 if dir.y > 0 else 1
		sprite.flip_h = false
	anim_time += delta * walk_fps
	var col: int = WALK_SEQUENCE[int(anim_time) % WALK_SEQUENCE.size()]
	sprite.frame = facing_row * 3 + col
	# small bob up on step frames
	sprite.offset.y = -2 if col != 0 else 0

func _start_dodge() -> void:
	is_dodging = true
	is_invincible = true
	dodge_dir = facing
	dodge_timer = dodge_time
	# cooldown starts now so it covers the dodge itself plus the wait after
	cooldown_timer = dodge_time + dodge_cooldown
	# half see-through so you can tell when you cant get hit
	modulate.a = 0.5
	sfx_dash.play()
	_play_combat_animation("dodge", 0.15 / maxf(dodge_time, 0.001))

func _end_dodge() -> void:
	var was_dodging := is_dodging
	is_dodging = false
	is_invincible = false
	modulate.a = 1.0
	if was_dodging:
		_stop_combat_animation()

func _attack() -> void:
	attack_timer = attack_cooldown
	_play_combat_animation("attack")
	sfx_attack.play()
	print("attack")
	# anything with a take_hit function gets hit, so davids fish just needs that function
	for body in attack_hitbox.get_overlapping_bodies():
		if body != self and body.has_method("take_hit"):
			body.take_hit(attack_damage)
			# no hitstop when the fish blocks, so a blocked hit doesnt feel like it landed
			if body.get("guard_active") != true:
				_hitstop(hitstop_on_hit)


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
			

# davids fish calls this when it hits the player
func take_damage() -> void:
	# dodging or still blinking from the last hit means the fish missed
	if is_invincible or grace_timer > 0.0:
		print("dodged!")
		return
	hits_taken += 1
	sfx_hurt.play()
	grace_timer = hit_grace_time
	_hitstop(hitstop_on_hurt)
	print("player got hit, total hits: ", hits_taken)
	got_hit.emit(hits_taken)
	

func _hitstop(duration: float) -> void:
	# slow the whole game way down for a moment
	Engine.time_scale = 0.05
	# timer ignores time scale, and resets through Engine so it still works if the player gets freed when the fight ends
	get_tree().create_timer(duration, true, false, true).timeout.connect(Engine.set.bind("time_scale", 1.0))
