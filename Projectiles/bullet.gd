extends Area2D
class_name Bullet

var velocity : Vector2 = Vector2(-100,0)
var parryable = true
var ghost_mode = true
var damage = 1
var excluded_bodies = []
var parried = false

func _ready() -> void:
	if parryable:
		$AnimatedSprite2D.play("default")
	else:
		$AnimatedSprite2D.play("unparryable")

func _physics_process(delta: float) -> void:
	position += velocity * delta

func _on_body_entered(body: Node2D) -> void:
	if (not ghost_mode or body is CharacterBody2D) and body not in excluded_bodies and body.visible:
		if body.has_method("take_damage"):
			body.take_damage(damage)
		queue_free()
			#TODO: particle effects lmao


func _on_body_exited(body: Node2D) -> void:
	ghost_mode = false
