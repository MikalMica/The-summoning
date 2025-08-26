extends CharacterBody2D

# Gravity from project settings
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# Constants of speed and fall speed
const SPEED = 300.0
const JUMP_SPEED = 400.0

# boolean to set dash active/inactive
var isDashActive = true

func _physics_process(delta: float) -> void:
	
	if !is_on_floor():
		velocity.y += gravity * delta
	
	if Input.is_action_just_pressed("jump"):
		
		if is_on_floor():
			velocity.y = -JUMP_SPEED
		elif isDashActive:
			#dash
			pass
	
	var direction = Input.get_axis("left_mov", "right_mov")
	if direction:
		velocity.x = SPEED * direction
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	move_and_slide()
