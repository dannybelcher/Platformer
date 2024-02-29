extends Area2D

signal water_state_changed(in_water)

var in_water = false

func _on_body_entered(body):
	in_water = true
	water_state_changed.emit(in_water)

func _on_body_exited(body):
	in_water = false
	water_state_changed.emit(in_water)
