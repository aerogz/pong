extends Control

@export var main_scene: PackedScene = preload("res://src/main.tscn")

func _ready() -> void:
	pass 
func _process(delta: float) -> void:
	pass

func _on_play_pressed() -> void:
	get_tree().change_scene_to_packed(main_scene)
func _on_exit_pressed() -> void:
	get_tree().quit()
