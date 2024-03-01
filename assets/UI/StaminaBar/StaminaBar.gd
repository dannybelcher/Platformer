			
extends Control

const STAMINA_ROW_SIZE = 10
const STAMINA_ROW_OFFSET = 10

@export var staminas: Sprite2D
#Called when the node enters the scene tree for the first time.
func _ready():
	for i in PlayerStats.max_stamina:
		var new_stamina = Sprite2D.new()
		new_stamina.texture = staminas.texture
		new_stamina.hframes = staminas.hframes
		$Node2D.add_child(new_stamina)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	for stamina in $Node2D.get_children():
		var index = stamina.get_index()
		
		var x = (index % STAMINA_ROW_SIZE) * STAMINA_ROW_OFFSET
		var y = (index / STAMINA_ROW_SIZE) * STAMINA_ROW_OFFSET
		
		stamina.position = Vector2(x, y)
		
		var last_stamina = floor(PlayerStats.current_stamina)
		if index > last_stamina:
			stamina.frame = 0
		if index == last_stamina:
			stamina.frame = (PlayerStats.current_stamina - last_stamina) * 4
		if index < last_stamina:
			stamina.frame = 4
