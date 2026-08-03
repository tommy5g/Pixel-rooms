extends CharacterBody2D

const SPEED = 140.0
const SPRINT_SPEED = 230.0
const SNEAK_SPEED = 90.0
const JUMP_VELOCITY = -330.0
const GRAVITY = 900.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var stand_col: CollisionShape2D = $CollisionShape2D
@onready var crouch_col: CollisionShape2D = $CollisionShape2Dsneak


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var dir := Input.get_axis("move_left", "move_right")
	var sprinting := Input.is_key_pressed(KEY_SHIFT)
	var sneaking := Input.is_key_pressed(KEY_CTRL) and not sprinting

	stand_col.set_deferred("disabled", sneaking)
	crouch_col.set_deferred("disabled", not sneaking)

	var speed := SPRINT_SPEED if sprinting else SNEAK_SPEED if sneaking else SPEED
	velocity.x = dir * speed

	var anim := "sneak_idle" if sneaking else "idle"
	if not is_on_floor():
		anim = "jump"
	elif dir != 0.0:
		anim = "sprint" if sprinting else "sneak" if sneaking else "walk"
	if sprite.animation != anim or not sprite.is_playing():
		sprite.play(anim)
	if dir != 0.0:
		sprite.flip_h = dir < 0

	move_and_slide()
