extends CharacterBody2D

@onready var animated_sprite_2d = $AnimatedSprite2D
@export var data: NPCData

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
		
	update_animation()
	move_and_slide()

func update_animation():
	animated_sprite_2d.play("idle")
