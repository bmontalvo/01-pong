extends StaticBody2D

@export var speed: float = 500.0
@export var input_prefix: String = "p1"
@export var is_ai: bool = false  # Add this - enables AI control
@export var ai_reaction_speed: float = 0.6  # Add this - 1.0 = perfect, lower = slower

var top_limit: float = 60
var bottom_limit: float = 660
var ball: CharacterBody2D = null # Reference to ball

func _ready() -> void:
	# Connect to theme change signal
	GameTheme.theme_changed.connect(_on_theme_changed)
	
	# Apply initial color
	apply_color()
	
	# Find the ball if AI is enabled
	if is_ai:
		# Wait a frame for scene to be ready
		await get_tree().process_frame
		ball = get_tree().get_first_node_in_group("ball")

func _physics_process(delta: float) -> void:
	var direction = 0.0
	
	if is_ai and ball != null:
		# AI logic: follow the ball
		direction = get_ai_direction()
	else:
		# Player input
		direction = Input.get_axis(input_prefix + "_up", input_prefix + "_down")
	
	position.y += direction * speed * delta
	position.y = clamp(position.y, top_limit, bottom_limit)

func get_ai_direction() -> float:
	# Calculate where the ball is relative to paddle center
	var ball_y = ball.position.y
	var paddle_y = position.y
	
	var difference = ball_y - paddle_y
	
	# Dead zone - don't move if close enough (makes AI less perfect)
	var dead_zone = 20.0
	if abs(difference) < dead_zone:
		return 0.0
	
	# Move toward ball, but scaled by reaction speed
	if difference > 0:
		return ai_reaction_speed  # Move down
	else:
		return -ai_reaction_speed  # Move up

func _on_theme_changed(_theme_name: String) -> void:
	apply_color()

func apply_color() -> void:
	if input_prefix == "p1":
		$Sprite2D.modulate = GameTheme.get_player1_color()
	elif input_prefix == "p2":
		$Sprite2D.modulate = GameTheme.get_player2_color()
