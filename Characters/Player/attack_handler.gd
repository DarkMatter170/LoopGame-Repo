extends Area2D

@onready var ani = $AnimatedSprite2D
@onready var player = get_parent()
@onready var parry_sound = preload("res://Assets/Sounds/ParrySound2.wav")

@export var LifeStealBar : TextureProgressBar

var is_attacking = false
var attack_time = 0.15
var can_attack = true
var hit_entities = []

func initiate_attack():
	ani.visible = true
	is_attacking = true
	
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("melee") and can_attack:
		initiate_attack()
	if is_attacking:
		ani.scale += delta/attack_time * Vector2(1,1) * 1
		for area in get_overlapping_areas():
			parry(area)
		for body in get_overlapping_bodies():
			if body.has_method("take_damage") and not body in hit_entities and body.visible:
				hit_entities.append(body)
				body.take_damage(1)
				if ProgressTracker.curr_loop == 2:
					LifeStealBar.value += 1
					if LifeStealBar.value >= LifeStealBar.max_value:
						player.take_damage(-1)
						LifeStealBar.value = 0
		if ani.scale.x >= 1:
			ani.visible = false
			is_attacking = false
			ani.scale = Vector2(0,0)
			$Timer.start()
			can_attack = false
			hit_entities = []

func parry(area: Area2D) -> void:
	if area is Bullet:
		if area.parryable and not area.parried and is_attacking:
			$HitstopHandler.hitstop(0.05)
			if ProgressTracker.curr_loop == 2:
				LifeStealBar.value += 1
				if LifeStealBar.value >= LifeStealBar.max_value:
					player.take_damage(-1)
					LifeStealBar.value = 0
			area.velocity *= -5
			area.parried = true
			area.ghost_mode = false
			area.excluded_bodies = [player]
			$AudioStreamPlayer2D.stream = parry_sound 
			$AudioStreamPlayer2D.play()


func _on_timer_timeout() -> void:
	can_attack = true
