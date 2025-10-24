extends Node2D

@export var loop2maps : Array[TileMapLayer]
@export var bossMusic : AudioStreamWAV
@export var idleMusic : AudioStreamWAV
@export var bosses : Array[CharacterBody2D]

func _ready() -> void:
	if ProgressTracker.curr_loop == 2:
		for map in loop2maps:
			map.visible = true
	for boss in bosses:
		if boss.has_signal("activated"):
			boss.activated.connect(_on_boss_started)


func _on_audio_stream_player_2d_finished() -> void:
	$AudioStreamPlayer2D.play()

func _on_boss_death():
	$AudioStreamPlayer2D.stream = idleMusic
	$AudioStreamPlayer2D.play()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player and $AudioStreamPlayer2D.stream != bossMusic:
		$AudioStreamPlayer2D.stream = bossMusic
		$AudioStreamPlayer2D.play()

func _on_boss_started():
	$AudioStreamPlayer2D.stream = bossMusic
	$AudioStreamPlayer2D.play()


func _on_area_2d_4_body_entered(body: Node2D) -> void:
	match ProgressTracker.curr_mode:
		ProgressTracker.MODES.NORMAL:
			if ProgressTracker.boss_defeats_normal.B3U:
				body.get_node("AnimationPlayer").final_cutscene()
				await body.get_node("AnimationPlayer").animation_finished
				await get_tree().create_timer(0.5).timeout
				get_tree().change_scene_to_file("res://lib/Credits.tscn")
			elif ProgressTracker.boss_defeats_normal.B3B and ProgressTracker.curr_loop == 1:
				get_tree().change_scene_to_file("res://lib/AllIsRevealed.tscn")
		ProgressTracker.MODES.HARD:
			if ProgressTracker.boss_defeats_hard.B3U:
				body.get_node("AnimationPlayer").final_cutscene()
				await body.get_node("AnimationPlayer").animation_finished
				await get_tree().create_timer(0.5).timeout
				get_tree().change_scene_to_file("res://lib/Credits.tscn")
			elif ProgressTracker.boss_defeats_hard.B3B and ProgressTracker.curr_loop == 1:
				get_tree().change_scene_to_file("res://lib/AllIsRevealed.tscn")
		ProgressTracker.MODES.INSANE:
			if ProgressTracker.boss_defeats_insane.B3U:
				body.get_node("AnimationPlayer").final_cutscene()
				await body.get_node("AnimationPlayer").animation_finished
				await get_tree().create_timer(0.5).timeout
				get_tree().change_scene_to_file("res://lib/Credits.tscn")
			elif ProgressTracker.boss_defeats_insane.B3B and ProgressTracker.curr_loop == 1:
				get_tree().change_scene_to_file("res://lib/AllIsRevealed.tscn")
		ProgressTracker.MODES.NIGHTMARE:
			if ProgressTracker.boss_defeats_nightmare.B3U:
				print("hi")
				for child in get_children():
					if child is not Player and child is Node2D:
						child.visible = false
				await get_tree().create_timer(3).timeout
				get_tree().change_scene_to_file("res://lib/Credits.tscn")
			elif ProgressTracker.boss_defeats_nightmare.B3B and ProgressTracker.curr_loop == 1:
				get_tree().change_scene_to_file("res://lib/AllIsRevealed.tscn")
