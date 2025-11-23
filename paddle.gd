extends StaticBody2D

@export var speed: float = 400.0
@export var input_prefix: String = "p1"

var top_limit: float = 60
var bottom_limit: float = 660

func _ready() -> void:
	# Connect to theme change signal
	GameTheme.theme_changed.connect(_on_theme_changed)
	
	# Apply initial color
	apply_color()

func _physics_process(delta: float) -> void:
	var direction = Input.get_axis(input_prefix + "_up", input_prefix + "_down")
	position.y += direction * speed * delta
	position.y = clamp(position.y, top_limit, bottom_limit)

func _on_theme_changed(_theme_name: String) -> void:
	apply_color()

func apply_color() -> void:
	if input_prefix == "p1":
		$Sprite2D.modulate = GameTheme.get_player1_color()
	elif input_prefix == "p2":
		$Sprite2D.modulate = GameTheme.get_player2_color()
