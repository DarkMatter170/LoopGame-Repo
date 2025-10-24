extends Node2D

func _ready() -> void:
	if ProgressTracker.hard_unlock:
		$Control/Button2.disabled = false
	if ProgressTracker.insane_unlock:
		$Control/Button3.disabled = false
	if ProgressTracker.nightmare_unlock:
		$Control/Button4.visible = true
		
func _on_button1_press():
	get_tree().change_scene_to_file("res://lib/HowToPlay.tscn")
	ProgressTracker.curr_mode = ProgressTracker.MODES.NORMAL
	ProgressTracker.curr_loop = 1
	ProgressTracker.boss_defeats_normal = {"B1B":false,"B2B":false,"B3B":false,"B1U":false,"B2U":false,"B3U":false}
	
func _on_button2_press():
	get_tree().change_scene_to_file("res://Testing/testing zone.tscn")
	ProgressTracker.curr_mode = ProgressTracker.MODES.HARD
	ProgressTracker.curr_loop = 1
	ProgressTracker.boss_defeats_hard = {"B1B":false,"B2B":false,"B3B":false,"B1U":false,"B2U":false,"B3U":false}


func _on_audio_stream_player_2d_finished() -> void:
	$AudioStreamPlayer2D.play()


func _on_button_3_pressed() -> void:
	get_tree().change_scene_to_file("res://Testing/testing zone.tscn")
	ProgressTracker.curr_mode = ProgressTracker.MODES.INSANE
	ProgressTracker.curr_loop = 1
	ProgressTracker.boss_defeats_insane = {"B3B":false,"B3U":false}


func _on_button_4_pressed() -> void:
	get_tree().change_scene_to_file("res://Testing/testing zone.tscn")
	ProgressTracker.curr_mode = ProgressTracker.MODES.NIGHTMARE
	ProgressTracker.curr_loop = 2
	ProgressTracker.boss_defeats_nightmare = {"B3B":false,"B3U":false}
