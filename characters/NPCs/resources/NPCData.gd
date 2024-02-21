class_name NPCData extends Resource

enum npc_type {
	generic, named, generic_shopkeeper, named_shopkeeper
}

enum faction_type {
	good, bad, gray
}

@export var name: String
@export var relationship_level = 50
@export var can_follow = false
@export var type: npc_type
@export var faction: faction_type 
@export var dialogue_script: DialogueResource
