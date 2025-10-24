extends ProgressBar

@export var character : Node2D
@export var iframe_time = 0.5
@onready var iframe_timer = $IframeTimer
@export var hurt_sound : AudioStreamWAV
@export var modColor = Color.DARK_RED
@export var hard_mult = 2.5
@export var unravel_mult = 1.5
var iframe = false

signal hp_empty

func _ready() -> void:
	if ProgressTracker.curr_mode != ProgressTracker.MODES.NORMAL:
		max_value *= hard_mult
		max_value = int(max_value)
	if ProgressTracker.curr_mode == ProgressTracker.MODES.NIGHTMARE and hard_mult < 1:
		max_value *= hard_mult
		max_value = int(max_value)
	value = max_value

func take_damage(amount): #NOTE: amount can be negative for healing
	if amount < 0 or not iframe:
		value -= amount
		if hurt_sound:
			$AudioStreamPlayer2D.stream = hurt_sound 
			$AudioStreamPlayer2D.play()
		if amount > 0 and character:
			var tw = get_tree().create_tween()
			character.modulate = Color(1,1,1,1)
			tw.tween_property(character,"modulate",modColor,0.125)
			tw.tween_property(character,"modulate",Color(1,1,1,1),0.125)
		if amount > 0 and iframe_time > 0:
			iframe = true
			iframe_timer.start(iframe_time)
	if value <= 0:
		print("DIE")
		value = 0
		hp_empty.emit()


func _on_iframe_timer_timeout() -> void:
	iframe = false
