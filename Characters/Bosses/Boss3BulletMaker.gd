extends BulletMaker
class_name BulletWallMaker

@export var facing : Vector2
@export var ghost : bool


var bullet_sep = 30
var bullets_in_wall = 18
@export var secondaryOwner : CharacterBody2D

func bullet_wall(speed):
	if ProgressTracker.curr_loop == 2:
		parent = secondaryOwner
	var facing_normal = Vector2(facing.y,-facing.x)
	for i in range(bullets_in_wall):
		var parryable = (ProgressTracker.curr_loop == 1 or int(i / 6) % 2 == 0)
		spawn_bullet(parryable,speed * facing,facing_normal * (i - bullets_in_wall/2) * bullet_sep ,ghost,0.25)

func _ready() -> void:
	pass
