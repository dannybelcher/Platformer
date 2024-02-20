extends Node

@export var max_health = 3.0
@export var current_health = 3.0

@export var max_mana = 5.0
@export var current_mana = 5.0

@export var max_stamina = 5.0
@export var current_stamina = 5.0

@export var melee_damage = 1
@export var current_projectile: PackedScene = load("res://shared/objects/weapons/projectiles/sword/sword.tscn")
@export var weapon_hitbox: PackedScene = load("res://shared/objects/weapons/weapon_hitbox.tscn")

func _process(delta):
	if Input.is_action_just_pressed("actionLeft"):
		current_projectile = load("res://shared/objects/weapons/projectiles/sword/sword.tscn")
	if Input.is_action_just_pressed("actionRight"):
		current_projectile = load("res://shared/objects/weapons/projectiles/fireball/fireball.tscn")
		
func update_health(health_bar, damage):
	current_health -= damage

func add(stat, amount):
	match stat:
		"health":
			current_health += amount
			if current_health > max_health:
				current_health = max_health
