extends StaticBody2D

func _ready() -> void:
	# Connect to theme change signal
	GameTheme.theme_changed.connect(_on_theme_changed)
	
	# Apply initial color
	apply_color()
	
func _on_theme_changed(_theme_name: String) -> void:
	apply_color()
	
func apply_color() -> void:
	$Sprite2D.modulate = GameTheme.get_wall_color()
