extends Node2D
class_name BulletMaker

@onready var bullet : PackedScene = preload("res://Projectiles/bullet.tscn")
@export var parent : CharacterBody2D

func spawn_bullet(parryable, velocity, position, ghost, scale):
	var b = bullet.instantiate()
	b.parryable = parryable
	b.velocity = velocity
	b.ghost_mode = ghost
	b.scale = Vector2(scale,scale)
	b.top_level = true
	b.global_position = position + global_position
	b.excluded_bodies = [parent]
	add_child(b)
