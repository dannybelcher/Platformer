extends Panel

@onready var item_display = $CenterContainer/Panel/ItemDisplay
@onready var label = $CenterContainer/Panel/Label

func update(slot: InventorySlot):
	print(0)
	if !slot:
		item_display.visible = false
		label.visible = false
	else:
		item_display.visible = true
		label.visible = true
		label.text = str(slot.current_amount)
