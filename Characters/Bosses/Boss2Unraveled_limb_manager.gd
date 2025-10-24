extends BulletMaker

var spread_angle = PI/12
var bullets_in_spread = 24
var bullet_speed = 600
var bullets_in_rain = 12

var wave_sep = 0.25
var final_sep = 0.5

signal pattern_complete

func bullet_spread():
	for i in range(bullets_in_spread):
		spawn_bullet(i % 2, bullet_speed * 0.5 * Vector2.from_angle(spread_angle * (i - bullets_in_spread/2)),Vector2(0,0),false,0.25)
	await get_tree().create_timer(final_sep).timeout
	pattern_complete.emit()

func bullet_rain():
	for i in range(bullets_in_rain):
		spawn_bullet(true,Vector2(0,bullet_speed),Vector2(30 * (i % 2 - 1/2) + 30 * sign(position.x),0),false,0.3)
		await get_tree().create_timer(wave_sep).timeout
	await get_tree().create_timer(wave_sep).timeout
	pattern_complete.emit()
		
func execute_attack(name):
	match name:
		"spread":
			bullet_spread()
		"rain":
			bullet_rain()
