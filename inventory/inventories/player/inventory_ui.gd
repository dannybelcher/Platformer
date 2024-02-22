extends Control

@onready var inventory: Inventory = preload("res://inventory/inventories/player/PlayerInventory.tres")
@onready var slots: Array = $NinePatchRect/GridContainer.get_children()

var is_open = false

func _ready():
	inventory.update.connect(update_slots)
	update_slots()
	visible = false
	is_open = false

func update_slots():
	print(1)
	for i in range(min(inventory.slots.size(), slots.size())):
		slots[i].update(inventory.slots[i])
	
func _process(delta):
	if Input.is_action_just_pressed("inventory_toggle"):
		toggle()

func toggle():
	visible = !visible
	is_open = !is_open
