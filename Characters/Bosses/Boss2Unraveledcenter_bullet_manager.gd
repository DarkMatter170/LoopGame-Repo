extends BulletMaker


var bullets_in_spread = 24
var bullet_speed = 600
var spiral_sep = PI/32
var bullets_in_spiral_wave = 8
var waves_in_star = 8
var waves_in_spiral = 8

var wave_sep = 0.25
var final_sep = 0.5

signal pattern_complete

func bullet_spread(offset, number):
	for i in range(number):
		spawn_bullet(i % 2, bullet_speed * 0.5 * Vector2.from_angle(2 * PI/number * (i - number/2) + offset),Vector2(0,0),false,0.25)

func bullet_star():
	for i in range(waves_in_star):
		bullet_spread(0,bullets_in_spread)
		await get_tree().create_timer(wave_sep).timeout
	await get_tree().create_timer(wave_sep).timeout
	pattern_complete.emit()
	
func bullet_spiral():
	for i in range(waves_in_spiral):
		bullet_spread(i * spiral_sep, bullets_in_spiral_wave)
		await get_tree().create_timer(wave_sep/2).timeout
	await get_tree().create_timer(wave_sep * 1.5).timeout
	pattern_complete.emit()

func execute_attack(name):
	match name:
		"star":
			bullet_star()
		"spiral":
			bullet_spiral()
