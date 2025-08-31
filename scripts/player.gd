extends CharacterBody2D

const SPEED = 130.0
const JUMP_VELOCITY = -300.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# gravity (add only to Y component)
	velocity.y += ProjectSettings.get_setting("physics/2d/default_gravity") * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# Replace UI actions with your gameplay actions if needed.
	var direction := Input.get_axis("move_left", "move_right")
	
	# Flip sprite based on direction
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true

	# Animations (this must be INSIDE the function)
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")

	# Horizontal movement: accelerate when input, otherwise decelerate smoothly
	if direction != 0:
		velocity.x = direction * SPEED
	else:
		# move_toward takes (value, target, max_delta)
		velocity.x = move_toward(velocity.x, 0, SPEED * delta)

	# Perform movement (CharacterBody2D uses its `velocity` property)
	move_and_slide()
