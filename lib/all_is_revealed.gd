extends Node2D


func _on_button_pressed() -> void:
	ProgressTracker.curr_loop = 2
	get_tree().change_scene_to_file("res://Testing/testing zone.tscn")
