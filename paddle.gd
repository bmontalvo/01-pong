extends CharacterBody2D

@export var speed: float = 400.0
@export var input_prefix: String = "p1"  # "p1" or "p2"

# Screen bounds (we'll set these properly in a moment)
var top_limit: float = 60
var bottom_limit: float = 660

func _physics_process(_delta: float) -> void:
	# Get input (-1 for up, 1 for down, 0 for nothing)
	var direction = Input.get_axis(input_prefix + "_up", input_prefix + "_down")
	
	# Set velocity
	velocity.y = direction * speed
	
	# Move the paddle
	move_and_slide()
	
	# Clamp position to stay on screen
	position.y = clamp(position.y, top_limit, bottom_limit)
