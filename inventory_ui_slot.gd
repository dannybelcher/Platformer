extends Panel

@onready var item_display = $CenterContainer/Panel/ItemDisplay
@onready var label = $CenterContainer/Panel/Label
var item: Item

func update(slot: InventorySlot):
	if slot.item == null:
		item_display.visible = false
		label.visible = false
		item = null
	else:
		item_display.visible = true
		item_display.texture = slot.item.texture
		label.visible = true
		label.text = str(slot.current_amount)
		item = slot.item


func _on_button_pressed():
	if(item):
		item.use()
