extends AnimatedSprite2D

var deathTicks = 0
var deathTime = 1.75
var is_dying = false

var moveDir = [Vector2(-1,-1),Vector2(1,-1),Vector2(1,1),Vector2(-1,1)]
var moveReversed = 1
var moveSpeed = 500
var moveIndex = 0
@export var deathSound : AudioStreamWAV
signal done

func die():
	play("death_flash")
	if deathSound:
		$AudioStreamPlayer2D.stream = deathSound
		$AudioStreamPlayer2D.play()
	get_tree().paused = true
	$CPUParticles2D.visible = true
	is_dying = true
	
func _process(delta: float) -> void:
	if is_dying:
		deathTicks += delta
		moveIndex = int(deathTicks * 4/(deathTime))
		moveReversed = (int(deathTicks * 8/(deathTime)) % 2) * 2 - 1
		position += moveSpeed * moveDir[moveIndex % moveDir.size()] * moveReversed * delta
		if deathTicks >= deathTime:
			get_tree().paused = false
			$CPUParticles2D.visible = false
			is_dying = false
			done.emit()
