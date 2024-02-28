extends CharacterBody2D

@export var data: NPCData
@onready var character = $Character

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
		
	update_animation()
	move_and_slide()

func update_animation():
	character.animation_player.play("idle")
