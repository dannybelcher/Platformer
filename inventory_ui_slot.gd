extends Panel

@onready var item_display = $CenterContainer/Panel/ItemDisplay
@onready var label = $CenterContainer/Panel/Label

func update(slot: InventorySlot):
	print(0)
	if slot.item == null:
		item_display.visible = false
		label.visible = false
	else:
		item_display.visible = true
		item_display.texture = slot.item.texture
		label.visible = true
		label.text = str(slot.current_amount)
