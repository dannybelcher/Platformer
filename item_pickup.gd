extends Node2D

@onready var sprite_2d = $Sprite2D
@onready var interact_area = $InteractArea

@export var item: Item

func _ready():
	interact_area.item = item
	interact_area.interact_label = item.name
	sprite_2d.texture = item.texture
