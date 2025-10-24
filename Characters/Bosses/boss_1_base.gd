extends CharacterBody2D

var attack_list = ["spread","spread","spread","wave","big_bullet","wave","spread","spread","spread"]
var attack_iter = 0
@export var movement_places : Array[Node2D]
@export var facings : Array[int]
var movement_index = 2
var is_idle = false
var curr_facing = -1
var active = false
@onready var recorded_HP = $HealthComponent.max_value

signal dead
signal activated

func _ready() -> void:
	if ProgressTracker.curr_loop != 1:
		queue_free()
		return
	match ProgressTracker.curr_mode:
		ProgressTracker.MODES.NORMAL:
			if ProgressTracker.boss_defeats_normal.B1B:
				dead.emit()
				queue_free()
				return
		ProgressTracker.MODES.HARD:
			if ProgressTracker.boss_defeats_hard.B1B:
				dead.emit()
				queue_free()
				return
	
func activate(body):
	if body is Player and not active:
		activated.emit()
		active = true
		position = movement_places[movement_index % movement_places.size()].position
		attack_iter = randi() % attack_list.size()
		$BulletManager.execute_attack(attack_list[attack_iter],curr_facing)
		recorded_HP = $HealthComponent.max_value

func _test_activate():
	position = movement_places[movement_index % movement_places.size()].position
	attack_iter = randi() % attack_list.size()
	$BulletManager.execute_attack(attack_list[attack_iter],curr_facing)
	recorded_HP = $HealthComponent.max_value

func _on_node_2d_pattern_complete() -> void:
	attack_iter += 1
	if float(recorded_HP - $HealthComponent.value)/$HealthComponent.max_value >= 0.25:
		movement_index += 1
		curr_facing = facings[movement_index % facings.size()]
		var tw = get_tree().create_tween()
		tw.tween_property(self,"global_position",movement_places[movement_index % movement_places.size()].global_position,0.1)
		#position = movement_places[movement_index % movement_places.size()].position
		recorded_HP = $HealthComponent.value
	if not is_idle:
		$BulletManager.execute_attack(attack_list[attack_iter % attack_list.size()],curr_facing)

func take_damage(damage):
	$HealthComponent.take_damage(damage)

func _on_move_timer_timeout() -> void:
	return
	if float(recorded_HP - $HealthComponent.value)/$HealthComponent.max_value >= 0.25:
		movement_index += 1
		curr_facing = facings[movement_index % facings.size()]
		await $BulletManager.pattern_complete
		position = movement_places[movement_index % movement_places.size()].position
		recorded_HP = $HealthComponent.value
	$MoveTimer.start()

func _on_health_component_hp_empty() -> void:
	$BulletManager.queue_free()
	$AnimatedSprite2D.die()
	await $AnimatedSprite2D.done
	dead.emit()
	match ProgressTracker.curr_mode:
		ProgressTracker.MODES.NORMAL:
			ProgressTracker.boss_defeats_normal.B1B = true
		ProgressTracker.MODES.HARD:
			ProgressTracker.boss_defeats_hard.B1B = true
	queue_free()
