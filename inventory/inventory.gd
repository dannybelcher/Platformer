class_name Inventory extends Resource

@export var items: Array[Item] = []

func add(item, quantity):
	if items.has(items):
		items[items.find(items)].current_stack += quantity
	else:
		item.current_stack += quantity
		items.push_back(item)
	print(items.size())
