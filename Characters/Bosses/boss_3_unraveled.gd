extends CharacterBody2D

var recorded_HP
var movement_index = 0
@export var movement_places : Array[Node2D]
var attack_index

var ripple_speed = 400
var ripple_sep = 0.5

var attacks = []
@export var bullet_managers : Array[BulletWallMaker]
var active = false

signal pattern_finished
signal died
signal activated

func _ready():
	if ProgressTracker.curr_loop != 2:
		visible = false
		return
	match ProgressTracker.curr_mode:
		ProgressTracker.MODES.NORMAL:
			if ProgressTracker.boss_defeats_normal.B3U:
				died.emit()
				queue_free()
				return
		ProgressTracker.MODES.HARD:
			if ProgressTracker.boss_defeats_hard.B3U:
				died.emit()
				queue_free()
				return
	
func activate(body):
	if body is Player and ProgressTracker.curr_loop == 2 and not active:
		active = true
		activated.emit()
		recorded_HP = $HealthComponent.value
		attack_index = randi() % bullet_managers.size()
		ripple_circle(attack_index,[1,-1][attack_index % 2])
		$MoveTimer.start()

func ripple_circle(start_index, direction):
	for i in range(bullet_managers.size()):
		var j = i * direction + start_index
		bullet_managers[j % bullet_managers.size()].bullet_wall(ripple_speed)
		await get_tree().create_timer(ripple_sep).timeout
	await get_tree().create_timer(ripple_sep).timeout
	pattern_finished.emit()

func _on_pattern_finished() -> void:
	attack_index += 1
	ripple_circle(attack_index,[1,-1][attack_index % 2])

func take_damage(damage):
	$HealthComponent.take_damage(damage)
	
func _on_move_timer_timeout() -> void:
	movement_index += 1
	var tw = get_tree().create_tween()
	tw.tween_property(self,"global_position",movement_places[movement_index % movement_places.size()].global_position,0.1)
	recorded_HP = $HealthComponent.value
	$MoveTimer.start()
	
func _on_health_component_hp_empty() -> void:
	for bm in bullet_managers:
		for child in bm.get_children():
			child.queue_free()
	$AnimatedSprite2D.die()
	await $AnimatedSprite2D.done
	ProgressTracker.hard_unlock = true
	died.emit()
	match ProgressTracker.curr_mode:
		ProgressTracker.MODES.NORMAL:
			ProgressTracker.boss_defeats_normal.B3U = true
		ProgressTracker.MODES.HARD:
			ProgressTracker.boss_defeats_hard.B3U = true
			ProgressTracker.insane_unlock = true
		ProgressTracker.MODES.INSANE:
			ProgressTracker.boss_defeats_insane.B3B = true
			ProgressTracker.nightmare_unlock = true
		ProgressTracker.MODES.NIGHTMARE:
			ProgressTracker.boss_defeats_nightmare.B3B = true
	queue_free()
