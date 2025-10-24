extends Node2D

@export var player : CharacterBody2D

var jump_max_height = 300 #TODO: change later.
var jump_curr_height = 0
var jump_vel = 1000

var walk_speed = 700

var dash_len = 500 #TODO: maybe separate vertical/horizontal dashes?
var dash_time = 0.125

var is_jumping = false
var is_coyote = false #dictates if in coyote frames
var can_coyote = true
var has_doublejump = true



func _physics_process(delta: float) -> void:
	var move_dir = Input.get_axis("left","right")
	player.velocity.x = move_dir * walk_speed
	if not is_jumping and not player.is_on_floor():
		if can_coyote and not is_coyote:
			is_coyote = true
			can_coyote = false
			$CoyoteTimer.start(0.1)
		player.velocity.y += delta * player.get_gravity().y * 4
	if is_jumping:
		jump_curr_height += jump_vel * delta
		if jump_curr_height >= jump_max_height or not Input.is_action_pressed("jump") or player.is_on_ceiling():
			player.velocity.y = -200
			jump_curr_height = 0
			is_jumping = false
			can_coyote = false
			is_coyote = false
	if Input.is_action_just_pressed("jump") and (player.is_on_floor() or is_coyote or has_doublejump > 0):
		is_jumping = true
		player.velocity.y = - jump_vel
		if not (player.is_on_floor() or is_coyote):
			has_doublejump -= 1
			jump_curr_height = jump_max_height / 3
	if player.is_on_floor():
		can_coyote = true
		has_doublejump = 1
	player.move_and_slide()


func _on_coyote_timer_timeout() -> void:
	is_coyote = false
