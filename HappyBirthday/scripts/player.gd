extends CharacterBody2D

# constant variables
const SPEED := 100
const JUMP_HEIGHT := 50

# node variables
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer2D = $"Jump Sound"

# normal variables
var gravity
var time_jump_apex := 0.3
var jump_force 
var is_collecting = false

func _physics_process(delta: float) -> void:
	
	# calculating jump force & hang time in the air
	gravity = (2 * JUMP_HEIGHT) / pow(time_jump_apex, 2)
	jump_force = gravity * time_jump_apex
	
	# adding gravity on character
	if not is_on_floor():
		velocity.y += gravity * delta
	
	# get input control for moving & stand still when collect the final pick up
	var direction := Input.get_axis("left", "right")
	if is_collecting:
		direction = 0
	else:
		velocity.x = direction * SPEED
	
	# get input control for jumping & stand still when collect the final pick up
	if Input.is_action_just_pressed("jump") and is_on_floor() and !is_collecting:
		jump_sound.play()
		velocity.y = -jump_force
		
	# play animations
	if is_on_floor():
		
		# flip the sprite to the correct direction
		if direction > 0:
			animated_sprite_2d.flip_h = false;
		elif direction < 0:
			animated_sprite_2d.flip_h = true;
		else:
			velocity.x = 0
		
		# play idle & run & collect
		if velocity.x == 0:
			if is_collecting:
				animated_sprite_2d.play("pickup")
			else:
				animated_sprite_2d.play("idle")
		else:
			animated_sprite_2d.play("walk")
			
	# checking y velocity & play jumping, fall animation
	else:
		if velocity.y < 0:
			animated_sprite_2d.play("jumping")
		elif velocity.y > 0:
			animated_sprite_2d.play("fall")
	
	# checking for collecting 
	collect(is_collecting)
	
	# move the player
	move_and_slide()

func collect(collected) -> void:
	is_collecting = collected

func _on_animated_sprite_2d_animation_finished() -> void:
	if (animated_sprite_2d.animation == "pickup"):
		is_collecting = false
