extends CharacterBody2D

signal scored(player)

@export var speed: float = 400.0

func _ready() -> void:
	# Connect to theme change signal
	GameTheme.theme_changed.connect(_on_theme_changed)
	
	# Apply initial color
	apply_color()
	reset_ball()

func reset_ball() -> void:
	# Center the ball
	position = get_viewport_rect().size / 2
	
	# Random starting angle between -45 and 45 degrees
	var angle = randf_range(-PI/4, PI/4)
	
	# Randomly choose left or right
	if randf() > 0.5:
		angle += PI  # Flip to other direction
	
	# Set velocity based on angle
	velocity = Vector2(cos(angle), sin(angle)) * speed

func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	
	if collision:
		# Bounce off whatever we hit
		velocity = velocity.bounce(collision.get_normal())
		
		# Optional: Add slight speed increase on paddle hit for excitement
		# if collision.get_collider().is_in_group("paddles"):
		#     velocity = velocity * 1.05

func _on_goal_entered(area: Area2D) -> void:
	if area.name == "LeftGoal":
		scored.emit(2)  # Player 2 scores (right paddle)
	elif area.name == "RightGoal":
		scored.emit(1)  # Player 1 scores (left paddle)
	
	reset_ball()

func _on_theme_changed(_theme_name: String) -> void:
	apply_color()

func apply_color() -> void:
	var ball_color = GameTheme.get_ball_color()
	$Sprite2D.modulate = ball_color
