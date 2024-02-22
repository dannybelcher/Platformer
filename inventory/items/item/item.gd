class_name Item
extends Resource

@export var name: String= ""
@export var description: String = ""
@export var stack_size: int
@export var texture: Texture2D
@export_enum("sword", "bow", "resource", "consumable", "special") var item_type: String


@export var attack: int
@export var add_health: int
@export var add_mana: int
@export var add_stamina: int

func use():
	print(item_type)
	match item_type:
		"sword":
			PlayerStats.melee_damage = attack
		"bow": 
			PlayerStats.ranged_damage = attack
		"consumable":
			PlayerStats.add("health", add_health)
			PlayerStats.add("mana", add_mana)
			PlayerStats.add("stamina", add_mana)
