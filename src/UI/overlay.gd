extends Control



func _ready() -> void:
	pass # Replace with function body.
func _process(delta: float) -> void:
	pass


func _on_game_manager_refresh_1(score: int) -> void:
	%Score1.text = str(score)
func _on_game_manager_refresh_2(score: int) -> void:
	%Score2.text = str(score)
