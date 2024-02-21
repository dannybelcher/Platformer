class_name NPCData extends Resource

enum npc_type {
	generic, named, generic_shop, named_shop
}

enum faction_type {
	good, bad, gray
}

@export var relationship_level = 50
@export var type: npc_type
@export var faction: faction_type 
@export var dialogue_script: DialogueResource
