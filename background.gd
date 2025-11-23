extends ColorRect

func _ready() -> void:
	GameTheme.theme_changed.connect(_on_theme_changed)
	
func _on_theme_changed(_theme_color: String) -> void:
	apply_color()

func apply_color() -> void:
	color = GameTheme.get_bg_color()
