extends Control

func pressplay() -> void:
	get_tree().change_scene_to_file("res://Scenes/world.tscn")

func pressquit() -> void:
	get_tree().quit()
