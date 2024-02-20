			
extends Control

const MAGIC_ROW_SIZE = 10
const MAGIC_ROW_OFFSET = 10

@export var magics: Sprite2D
#Called when the node enters the scene tree for the first time.
func _ready():
	for i in PlayerStats.max_mana:
		var new_magic = Sprite2D.new()
		new_magic.texture = magics.texture
		new_magic.hframes = magics.hframes
		$Node2D.add_child(new_magic)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	for magic in $Node2D.get_children():
		var index = magic.get_index()
		
		var x = (index % MAGIC_ROW_SIZE) * MAGIC_ROW_OFFSET
		var y = (index / MAGIC_ROW_SIZE) * MAGIC_ROW_OFFSET
		
		magic.position = Vector2(x, y)
		
		var last_magic = floor(PlayerStats.current_mana)
		if index > last_magic:
			magic.frame = 0
		if index == last_magic:
			magic.frame = (PlayerStats.current_mana - last_magic) * 4
		if index < last_magic:
			magic.frame = 4
