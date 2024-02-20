extends Node2D

@onready var player_health_bar = $CanvasLayer/PlayerHealthBar

func _ready():
	if Global.door_name:
		var door_node = find_child(Global.door_name)
		if door_node:
			$Player.global_position = door_node.find_child("SpawnPoint").global_position
	print(get_tree().get_nodes_in_group("Enemy"))

func _on_boundary_area_entered(area):
	get_tree().reload_current_scene()
