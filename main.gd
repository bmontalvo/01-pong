extends Node2D

var player1_score: int = 0
var player2_score: int = 0
var winning_score: int = 5
var game_over: bool = false 

@onready var player1_label = $UI/Player1Score
@onready var player2_label = $UI/Player2Score
@onready var background = $Background  # Make sure you have this node
@onready var score_sound = $ScoreSound
@onready var game_over_label = $UI/GameOverLabel
@onready var restart_label = $UI/RestartLabel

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
	
	if event.is_action_pressed('ui_accept') and game_over:
		restart_game()
		
func _on_ball_scored(player: int) -> void:
	if game_over:
		return

	if player == 1:
		player1_score += 1
	elif player == 2:
		player2_score += 1
	
	score_sound.play()
	update_score_display()
	
	# Check for win condition
	check_win_condition()

func check_win_condition() -> void:
	if player1_score >= winning_score:
		end_game(1)
	elif player2_score >= winning_score:
		end_game(2)

func end_game(winner: int) -> void:
	game_over = true
	
	# Stop the ball
	var ball = get_node("Ball")
	ball.velocity = Vector2.ZERO
	ball.set_physics_process(false)  # Disable ball movement
	
	# Show game over UI
	game_over_label.text = "PLAYER " + str(winner) + " WINS!"
	game_over_label.visible = true
	restart_label.visible = true

func restart_game() -> void:
	game_over = false
	player1_score = 0
	player2_score = 0
	
	# Hide game over UI
	game_over_label.visible = false
	restart_label.visible = false
	
	# Reset ball
	var ball = get_node("Ball")
	ball.set_physics_process(true)
	ball.reset_ball()
	
	update_score_display()
	
func update_score_display() -> void:
	player1_label.text = str(player1_score)
	player2_label.text = str(player2_score)

func _on_theme_changed(_theme_name: String) -> void:
	apply_theme()

func apply_theme() -> void:
	# Update background
	background.color = GameTheme.get_bg_color()
	
	# Update UI colors
	player1_label.add_theme_color_override("font_color", GameTheme.get_ui_color())
	player2_label.add_theme_color_override("font_color", GameTheme.get_ui_color())
	# Note: Paddles, ball, and walls will update themselves via their own scripts
