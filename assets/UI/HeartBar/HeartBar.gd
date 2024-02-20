extends Control

const HEART_ROW_SIZE = 10
const HEART_ROW_OFFSET = 10

@export var hearts: Sprite2D
#Called when the node enters the scene tree for the first time.
func _ready():
	for i in PlayerStats.max_health:
		var new_heart = Sprite2D.new()
		new_heart.texture = hearts.texture
		new_heart.hframes = hearts.hframes
		$Node2D.add_child(new_heart)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	for heart in $Node2D.get_children():
		var index = heart.get_index()
		
		var x = (index % HEART_ROW_SIZE) * HEART_ROW_OFFSET
		var y = (index / HEART_ROW_SIZE) * HEART_ROW_OFFSET
		
		heart.position = Vector2(x, y)
		
		var last_heart = floor(PlayerStats.current_health)
		if index > last_heart:
			heart.frame = 0
		if index == last_heart:
			heart.frame = (PlayerStats.current_health - last_heart) * 4
		if index < last_heart:
			heart.frame = 4
