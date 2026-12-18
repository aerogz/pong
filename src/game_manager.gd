extends Node

signal refresh1(score: int)
signal refresh2(score: int)

static var score1: int
static var score2: int
func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("escape"):
		get_tree().paused = true
		%UI/EscScene.show()

func _on_player_1_scored() -> void:
	pass
func _on_player_2_scored() -> void:
	pass
func _on_player_1_missed() -> void:
	score2 += 1
	refresh2.emit(score2)	
func _on_player_2_missed() -> void:
	score1 += 1
	refresh1.emit(score1)	


func _on_esc_scene_back_to_game() -> void:
	get_tree().paused = false
	%UI/EscScene.hide()
