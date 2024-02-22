extends Node

@export var max_health = 3.0
@export var current_health = 3.0

@export var max_mana = 5.0
@export var current_mana = 5.0

@export var max_stamina = 5.0
@export var current_stamina = 5.0

@export var melee_damage = 1
@export var ranged_damage = 1

@export var current_projectile: PackedScene = load("res://objects/weapons/projectiles/sword/sword.tscn")
@export var weapon_hitbox: PackedScene = load("res://objects/weapons/weapon_hitbox.tscn")

func _process(delta):
	if Input.is_action_just_pressed("actionLeft"):
		current_projectile = load("res://objects/weapons/projectiles/sword/sword.tscn")
	if Input.is_action_just_pressed("actionRight"):
		current_projectile = load("res://objects/weapons/projectiles/fireball/fireball.tscn")
		
func update_health(damage):
	current_health -= damage

func add(stat, amount):
	match stat:
		"health":
			current_health += amount
			if current_health > max_health:
				current_health = max_health
		"mana":			
			current_mana += amount
			if current_mana > max_mana:
				current_mana = max_mana
		"stamina":			
			current_stamina += amount
			if current_stamina > max_stamina:
				current_stamina = max_stamina
