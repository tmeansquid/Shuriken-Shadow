extends CharacterBody2D
@onready var agent: NavigationAgent2D = $NavigationAgent2D


const SPEED = 100.0
const JUMP_VELOCITY = -400.0

var player=null

func _ready() -> void:
	add_to_group("pirate")
	agent.radius=6.0
	player = get_tree().get_first_node_in_group("player")
	agent.target_position=player.global_position


func _physics_process(delta: float) -> void:
	if agent.is_navigation_finished():
		return
	var next_point=agent.get_next_path_position()
	var direction = (next_point-global_position).normalized()
	velocity=direction*SPEED
	move_and_slide()
