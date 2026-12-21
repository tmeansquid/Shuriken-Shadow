extends CharacterBody2D
@onready var sprite: AnimatedSprite2D = $sprite

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _ready() -> void:
	add_to_group("player")

func _physics_process(_delta: float) -> void:

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if Input.is_action_just_pressed("left"):
		velocity.x = -SPEED
		sprite.flip_h=true	
	if Input.is_action_just_pressed("right"):
		velocity.x = SPEED
		sprite.flip_h=false
	if Input.is_action_just_pressed("up"):
		velocity.y = -SPEED
	if Input.is_action_just_pressed("down"):
		velocity.y = SPEED
	#var directionx := Input.get_axis("left", "right")
	#if directionx:
		#velocity.x = directionx * SPEED
		#if directionx<0:
			#sprite.flip_h=true
		#else:
			#sprite.flip_h=false
	#
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
	#var directiony := Input.get_axis("up", "down")
	#if directiony:
		#velocity.y = directiony * SPEED
	#else:
		#velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()
