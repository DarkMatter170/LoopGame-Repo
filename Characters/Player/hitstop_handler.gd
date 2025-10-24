extends Node2D

var in_hitstop = false
var hitstop_ticks = 0
var max_ticks = 0

func hitstop(time):
	get_tree().paused = true
	max_ticks = time
	in_hitstop = true

func _process(delta):
	if in_hitstop:
		hitstop_ticks += delta
		if hitstop_ticks > max_ticks:
			hitstop_ticks = 0
			get_tree().paused = false
			in_hitstop = false
