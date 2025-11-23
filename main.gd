extends Node2D

var player1_score: int = 0
var player2_score: int = 0

@onready var player1_label = $UI/Player1Score
@onready var player2_label = $UI/Player2Score

func _ready() -> void:
	# Connect to ball's scored signal
	var ball = get_node("Ball")  # Adjust path if needed
	ball.scored.connect(_on_ball_scored)
	
	# Initialize score display
	update_score_display()

func _on_ball_scored(player: int) -> void:
	if player == 1:
		player1_score += 1
	elif player == 2:
		player2_score += 1
	
	update_score_display()

func update_score_display() -> void:
	player1_label.text = str(player1_score)
	player2_label.text = str(player2_score)
