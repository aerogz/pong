extends Control

signal back_to_game()

func _on_play_pressed() -> void:
	back_to_game.emit()
func _on_exit_pressed() -> void:
	get_tree().quit()
