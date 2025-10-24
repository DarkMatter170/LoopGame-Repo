extends BulletMaker



func _on_timer_timeout() -> void:
	#spawn_ring(0)
	#await get_tree().create_timer(0.1).timeout
	#spawn_ring(PI/20)
	spawn_bullet([true,false].pick_random(),Vector2(-400,0),Vector2(0,0),false,0.25)
	await get_tree().create_timer(0.1).timeout
	spawn_bullet([true,false].pick_random(),Vector2(-400,0),Vector2(0,0),false,0.25)

func spawn_ring(offset_angle):
	for i in range(20):
		spawn_bullet([true,false][i%2],-400 * Vector2.from_angle(2 * PI * i/20 + offset_angle),Vector2(0,0),false,0.25)
