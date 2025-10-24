extends CPUParticles2D

var deathTicks = 0
var deathTime = 1
var is_dying = false

@export var camera : Camera2D

var cameraDir = [Vector2(-1,-1),Vector2(1,-1),Vector2(1,1),Vector2(-1,1)]
var cameraReversed = 1
var cameraSpeed = 300
var cameraIndex = 0

func die():
	get_parent().position += Vector2(0,-50)
	camera.position -= Vector2(0,-50)
	get_tree().paused = true
	visible = true
	is_dying = true
	$AudioStreamPlayer2D.play()
	
func _process(delta: float) -> void:
	if is_dying:
		deathTicks += delta
		cameraIndex = int(deathTicks * 4/(deathTime))
		cameraReversed = (int(deathTicks * 8/(deathTime)) % 2) * 2 - 1
		camera.position += cameraSpeed * cameraDir[cameraIndex % cameraDir.size()] * cameraReversed * delta
		if deathTicks >= deathTime:
			get_tree().paused = false
			visible = false
			is_dying = false
			get_tree().reload_current_scene()
