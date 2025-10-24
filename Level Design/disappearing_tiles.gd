class_name DisappearingTiles
extends TileMapLayer


# Called when the node enters the scene tree for the first time.
func _on_disappear_request():
	collision_enabled = false
	visible = false
	
func reset(body):
	if body is Player:
		collision_enabled = true
		visible = true
		
func reset_no_body():
	collision_enabled = true
	visible = true
