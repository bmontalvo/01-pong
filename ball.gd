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
	
	check_scoring()
	
	if collision:
		# Bounce off whatever we hit
		velocity = velocity.bounce(collision.get_normal())
		
		# Play appropriate sound based on what we hit
		var collider = collision.get_collider()
		if collider.is_in_group("paddles"):
			$PaddleSoundHit.play()
		else:
			# Hit a wall
			$WallHitSound.play()

func check_scoring() -> void:
	var screen_size = get_viewport_rect().size
	
	if position.x < 0:  # Position check, not Area2D signal
		scored.emit(2)
		reset_ball()
	elif position.x > screen_size.x:
		scored.emit(1)
		reset_ball()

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
