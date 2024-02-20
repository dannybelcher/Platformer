class_name Interactable extends Area2D

@onready var label = %Label

@export var is_automatic = false

#print values
@export var interact_label = "text"
@export var interact_type = "print_text"
@export var interact_value = "value"

#dialogue values
@export var dialogue_script: DialogueResource = load("")

#door values
@export var connecting_door_name = ""
@export_file var next_scene

#item values
@export var item_type = ""

func _ready():
	label.text = ""
	
func enter():
	label.text = interact_label
	
func exit():
	label.text = ""
	
func interact():
	match interact_type:
			"print_text": 
				print(interact_value)
			"dialogue":
				DialogueManager.show_example_dialogue_balloon(dialogue_script, "start")
				await DialogueManager.dialogue_ended
			"enter_door": 
				Global.door_name = connecting_door_name
				get_tree().change_scene_to_file(next_scene)
			"item": 
				match item_type:
					"health":
						PlayerStats.add("health", 1)
