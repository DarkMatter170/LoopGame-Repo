extends BulletMaker

var bullets_in_wave = 5
var wave_sep = 0.5
var bullets_in_spread = 16
var spread_angle = PI/24
var bullet_speed = 800

signal pattern_complete

func execute_attack(name, direction):
	match name:
		"wave":
			bullet_wave(direction)
		"spread":
			bullet_spread(direction)
		"big_bullet":
			big_bullet(direction)

func bullet_wave(direction):
	for i in range(bullets_in_wave):
		spawn_bullet((i % 2 == 0),Vector2(bullet_speed * direction, 0), Vector2(0,0),true,0.5)
		await get_tree().create_timer(wave_sep).timeout
	pattern_complete.emit()

func bullet_spread(direction):
	for i in range(bullets_in_spread):
		spawn_bullet((i % 3 != 0), bullet_speed * direction * Vector2.from_angle(spread_angle * (i - bullets_in_spread/2)),Vector2(0,0),true,0.35)
	await get_tree().create_timer(wave_sep).timeout
	pattern_complete.emit()

func big_bullet(direction):
	spawn_bullet(false, bullet_speed/2 * direction * Vector2(1,0), Vector2(0,-25), true, 0.75)
	await get_tree().create_timer(wave_sep * 2).timeout
	pattern_complete.emit()
