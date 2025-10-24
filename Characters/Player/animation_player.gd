extends AnimationPlayer

func final_cutscene():
	get_tree().paused = true
	play("new_animation")
	await animation_finished
	get_tree().paused = false
