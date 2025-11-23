extends Node2D

var player1_score: int = 0
var player2_score: int = 0

@onready var player1_label = $UI/Player1Score
@onready var player2_label = $UI/Player2Score
@onready var theme_label = $UI/ThemeName
@onready var background = $Background  # Make sure you have this node

func _ready() -> void:
	var ball = get_node("Ball")
	ball.scored.connect(_on_ball_scored)
	
	# Connect to theme change signal
	GameTheme.theme_changed.connect(_on_theme_changed)
	
	# Apply initial theme
	apply_theme()
	update_score_display()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("cycle_theme"):
		GameTheme.cycle_theme()

func _on_ball_scored(player: int) -> void:
	$ScoreSound.play()
	if player == 1:
		player1_score += 1
	elif player == 2:
		player2_score += 1
	
	update_score_display()

func update_score_display() -> void:
	player1_label.text = str(player1_score)
	player2_label.text = str(player2_score)

func _on_theme_changed(theme_name: String) -> void:
	theme_label.text = str(theme_name)
	apply_theme()

func apply_theme() -> void:
	# Update background
	background.color = GameTheme.get_bg_color()
	
	# Update UI colors
	player1_label.add_theme_color_override("font_color", GameTheme.get_ui_color())
	player2_label.add_theme_color_override("font_color", GameTheme.get_ui_color())
	theme_label.add_theme_color_override("font_color", GameTheme.get_ui_color())
	# Note: Paddles, ball, and walls will update themselves via their own scripts
