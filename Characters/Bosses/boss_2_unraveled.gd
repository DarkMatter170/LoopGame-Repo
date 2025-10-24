extends CharacterBody2D

@onready var limb_managers = $LimbBulletManagers.get_children()
@onready var center_manager = $CenterBulletManager

@export var movement_places : Array[Node2D]
var attack_list = [
	["center","spiral"],["center","star"],["center","spiral"],
	["center","spiral"],["limbs","spread"],["limbs","spread"],
	["center","star"],["center","star"],["limbs","spread"],
	["limbs","spread"],["center","spiral"],["limbs","spread"]]

var recorded_HP
var movement_index = 0
var attack_index
var active = false

signal dead
signal activated

func _ready():
	if ProgressTracker.curr_loop != 2:
		visible = false
		return
	match ProgressTracker.curr_mode:
		ProgressTracker.MODES.NORMAL:
			if ProgressTracker.boss_defeats_normal.B2U:
				dead.emit()
				queue_free()
				return
		ProgressTracker.MODES.HARD:
			if ProgressTracker.boss_defeats_hard.B2U:
				dead.emit()
				queue_free()
				return
	
func activate(body):
	if body is Player and ProgressTracker.curr_loop == 2 and not active:
		active = true
		activated.emit()
		recorded_HP = $HealthComponent.value
		attack_index = randi() % attack_list.size()
		_on_pattern_complete()
		$MoveTimer.start()

func _on_pattern_complete() -> void:
	attack_index += 1
	print(attack_index)
	match attack_list[attack_index % attack_list.size()][0]:
		"limbs":
			for limb in limb_managers:
				limb.execute_attack(attack_list[attack_index % attack_list.size()][1])
		"center":
			center_manager.execute_attack(attack_list[attack_index % attack_list.size()][1])
			
func _on_move_timer_timeout() -> void:
	movement_index += 1
	var tw = get_tree().create_tween()
	tw.tween_property(self,"global_position",movement_places[movement_index % movement_places.size()].global_position,0.1)
	recorded_HP = $HealthComponent.value
	$MoveTimer.start()

func take_damage(damage):
	$HealthComponent.take_damage(damage)
	
func _on_health_component_hp_empty() -> void:
	$CenterBulletManager.queue_free()
	for bm in limb_managers:
		bm.queue_free()
	$AnimatedSprite2D.die()
	await $AnimatedSprite2D.done
	match ProgressTracker.curr_mode:
		ProgressTracker.MODES.NORMAL:
			ProgressTracker.boss_defeats_normal.B2U = true
		ProgressTracker.MODES.HARD:
			ProgressTracker.boss_defeats_hard.B2U = true
	dead.emit()
	queue_free()
