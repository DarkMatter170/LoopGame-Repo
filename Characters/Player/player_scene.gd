extends CharacterBody2D
class_name Player

@onready var HealthComponent = $HealthComponent
@onready var AttackHandle = $AttackHandler
var facing = 1

func _ready() -> void:
	if ProgressTracker.curr_loop == 2:
		$AnimatedSprite2D.play("Unraveled")
	if ProgressTracker.curr_mode == ProgressTracker.MODES.HARD:
		$LifestealBar.max_value *= 2

func take_damage(damage):
	HealthComponent.take_damage(damage)

func _physics_process(delta: float) -> void:
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
		facing = -1
		$AttackHandler/AnimatedSprite2D.flip_h = true
	elif velocity.x > 0:
		facing = 1
		$AnimatedSprite2D.flip_h = false
		$AttackHandler/AnimatedSprite2D.flip_h = false
	AttackHandle.position.x = abs(AttackHandle.position.x) * facing
	$AttackHandler/AnimatedSprite2D.position.x = abs($AttackHandler/AnimatedSprite2D.position.x) * facing


func _on_health_component_hp_empty() -> void:
	if ProgressTracker.curr_mode == ProgressTracker.MODES.NIGHTMARE:
		ProgressTracker.curr_loop = 1
	$CPUParticles2D.die()
