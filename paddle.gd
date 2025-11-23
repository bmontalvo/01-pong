extends StaticBody2D  # Changed from CharacterBody2D

@export var speed: float = 400.0
@export var input_prefix: String = "p1"

var top_limit: float = 60
var bottom_limit: float = 660

func _physics_process(delta: float) -> void:
	# Get input
	var direction = Input.get_axis(input_prefix + "_up", input_prefix + "_down")
	
	# Move the paddle directly (no velocity needed for StaticBody2D)
	position.y += direction * speed * delta
	
	# Clamp position
	position.y = clamp(position.y, top_limit, bottom_limit)
