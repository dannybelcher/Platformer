extends Panel

@onready var item_display = $CenterContainer/Panel/ItemDisplay

func update(slot: InventorySlot):
	if !slot:
		item_display.visible = false
	else:
		item_display.visible = true
i		item_display.texture = slot.item.texture
