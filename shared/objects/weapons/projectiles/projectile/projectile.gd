extends Node2D

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var area_2d = $Area2D

@export var direction = 1
@export var speed = 200.0;
@export var lifetime = 2.0
@export var damage = .5
@export var stamina_cost = 0.0
@export var mana_cost = 1.0

var hit = false
# Called when the node enters the scene tree for the first time.
func _ready():
	if(direction == -1): 
		animated_sprite_2d.flip_h = true
	animated_sprite_2d.play("default")
	await get_tree().create_timer(lifetime).timeout
	die()
	
func _physics_process(delta):
	position.x += speed * delta * direction
	
func die():
	queue_free()

func _on_area_2d_area_entered(area):
	queue_free()
	area.get_parent().hit(damage)

