extends Node

# Theme definitions
var themes = {
	"classic": {
		"name": "Classic Atari",
		"player1": Color("#FFFFFF"),  # White
		"player2": Color("#FFFFFF"),  # White
		"ball": Color("#FFFFFF"),     # White
		"wall": Color("#FFFFFF"),     # White
		"bg": Color("#000000"),       # Black
		"ui": Color("#FFFFFF")        # White
	},
	"neon": {
		"name": "Neon Nights",
		"player1": Color("#00FF41"),  # Neon green
		"player2": Color("#FF006E"),  # Hot pink
		"ball": Color("#FFFF00"),     # Yellow
		"wall": Color("#00D9FF"),     # Cyan
		"bg": Color("#000000"),       # Black
		"ui": Color("#FFFFFF")        # White
	},
	"cyberpunk": {
		"name": "Cyberpunk",
		"player1": Color("#FF00FF"),  # Magenta
		"player2": Color("#00FFFF"),  # Cyan
		"ball": Color("#FFFF00"),     # Yellow
		"wall": Color("#FF0080"),     # Hot pink
		"bg": Color("#0A0A0A"),       # Almost black
		"ui": Color("#00FFFF")        # Cyan
	},
	"matrix": {
		"name": "Matrix Terminal",
		"player1": Color("#00FF00"),  # Green
		"player2": Color("#00FF00"),  # Green
		"ball": Color("#00FF00"),     # Green
		"wall": Color("#00FF00"),     # Green
		"bg": Color("#000000"),       # Black
		"ui": Color("#00FF00")        # Green
	},
	"sunset": {
		"name": "Sunset Vibes",
		"player1": Color("#FF6B35"),  # Orange
		"player2": Color("#F7931E"),  # Golden
		"ball": Color("#FFF275"),     # Light yellow
		"wall": Color("#C9184A"),     # Red-pink
		"bg": Color("#1A1423"),       # Dark purple
		"ui": Color("#FFE66D")        # Pale yellow
	}
}

# Theme management
var theme_names = ["classic", "neon", "cyberpunk", "matrix", "sunset"]
var current_theme_index = 1  # Start with "neon"
var current_theme_name = "neon"

signal theme_changed(theme_name)

func _ready() -> void:
	print("GameTheme autoload ready. Current theme: ", get_current_theme()["name"])

func get_current_theme() -> Dictionary:
	return themes[current_theme_name]

func cycle_theme() -> void:
	current_theme_index = (current_theme_index + 1) % theme_names.size()
	current_theme_name = theme_names[current_theme_index]
	print("Theme changed to: ", get_current_theme()["name"])
	theme_changed.emit(current_theme_name)

# Convenience accessors
func get_player1_color() -> Color:
	return get_current_theme()["player1"]

func get_player2_color() -> Color:
	return get_current_theme()["player2"]

func get_ball_color() -> Color:
	return get_current_theme()["ball"]

func get_wall_color() -> Color:
	return get_current_theme()["wall"]

func get_bg_color() -> Color:
	return get_current_theme()["bg"]

func get_ui_color() -> Color:
	return get_current_theme()["ui"]
