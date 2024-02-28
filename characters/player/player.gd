class_name Player extends CharacterBody2D

@export var movement_data : PlayerMovementData
@export var inventory: Inventory

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var coyote_jump_timer = $CoyoteJumpTimer
@onready var starting_position = global_position
@onready var weapon_hitbox = $WeaponHitbox
@onready var all_interactions = []
@onready var character = $Character

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var attacking = false
var shooting = false
var has_hit = false
var is_hit = false
var is_dying = false
var is_interacting = false
var current_projectile = null

const secondary_jump_power = 0.8
		
func _physics_process(delta):
	if(PlayerStats.current_health <= 0):
		die()
	
	if(not is_dying and not is_interacting): 
		if Input.is_action_just_pressed("meleeAttack"):
			meleeAttack()
		if Input.is_action_just_pressed("rangedAttack"):
			rangedAttack()
		if Input.is_action_just_pressed("interact"):
			interact()
		apply_gravity(delta)
		handle_jump()
		var input_axis = Input.get_axis("move_left", "move_right")
		apply_acceleration(input_axis, delta)
		apply_air_acceleration(input_axis, delta)
		apply_friction(input_axis, delta )
		apply_air_resistance(input_axis, delta)
		update_animation(input_axis)
		var was_on_floor = is_on_floor()
		move_and_slide()
		var just_left_ledge = was_on_floor and not is_on_floor() and velocity.y >= 0
		if just_left_ledge:
			coyote_jump_timer.start()

#MOVEMENT
###########################################
func apply_gravity(delta):
	if not is_on_floor():
		velocity.y += gravity * delta * movement_data.gravity_scale
		
func handle_jump():
	if is_on_floor() or coyote_jump_timer.time_left > 0.0:
		if Input.is_action_just_pressed("jump"):
			velocity.y = movement_data.jump_velocity
	if not is_on_floor(): 
		if Input.is_action_just_released("jump") and velocity.y < movement_data.jump_velocity / movement_data.jump_velocity_modifier:
			velocity.y = movement_data.jump_velocity / movement_data.jump_velocity_modifier
		 
func apply_friction(input_axis, delta):
	if input_axis == 0 and is_on_floor():
		velocity.x = move_toward(velocity.x, 0, movement_data.friction * delta)
		
func apply_air_resistance(input_axis, delta):
	if input_axis == 0:
		velocity.x = move_toward(velocity.x, 0, movement_data.air_resistance * delta)
			
func apply_acceleration(input_axis, delta):
	if input_axis != 0:
		velocity.x = move_toward(velocity.x, movement_data.speed * input_axis, movement_data.acceleration * delta)

func apply_air_acceleration(input_axis, delta):
	if input_axis == 0:
		velocity.x - move_toward(velocity.x, movement_data.speed * input_axis, movement_data.air_acceleration * delta)

#COMBAT
###########################################
func meleeAttack():
	if not attacking and not shooting:
		attacking = true
		animated_sprite_2d.play("meleeAttack2")
	
func rangedAttack():
	if not shooting and not attacking:
		current_projectile = PlayerStats.current_projectile.instantiate()
	
		if(PlayerStats.current_mana >= current_projectile.mana_cost and PlayerStats.current_stamina >= current_projectile.stamina_cost):
			shooting = true
			animated_sprite_2d.play("rangedAttack")

func melee():
	if(not has_hit): 
		if character.sprites.get_children()[0].flip_h:
			weapon_hitbox.position.x = -12
		else:
			weapon_hitbox.position.x = 12
		
		var overlapping_areas = weapon_hitbox.get_overlapping_areas()
		
		for area in overlapping_areas:
			if area.get_parent() is Enemy:
				area.get_parent().hit(PlayerStats.melee_damage)
				has_hit = true

func fire():
		current_projectile.find_child("Area2D").set_collision_mask_value(4, true)
		current_projectile.find_child("Area2D").set_collision_mask_value(1, false)
		current_projectile.find_child("Area2D").set_collision_mask_value(2, false)
		current_projectile.position.x = position.x + 2.0
		current_projectile.position.y = position.y - 10.0
		if character.sprites.get_children()[0].flip_h:
			current_projectile.direction = -1
		else:
			current_projectile.direction = 1
		
		PlayerStats.current_mana -= current_projectile.mana_cost
		PlayerStats.current_stamina -= current_projectile.stamina_cost
		
		get_tree().get_root().get_child(2).add_child(current_projectile)
		
func die():
	is_dying = true
	animated_sprite_2d.play("final_hit")
	
func reset():
	get_tree().reload_current_scene()
	PlayerStats.current_health = PlayerStats.max_health
	is_dying = false
	
func hit(damage):
	if !is_hit:
		is_hit = true
		animated_sprite_2d.play("hit")
		PlayerStats.update_health(damage)



#INTERACTION
###########################################
func _on_interaction_detector_area_entered(area):
	all_interactions.insert(0, area)
	all_interactions[0].enter()
	if(all_interactions[0].is_automatic):
		interact()
	
func _on_interaction_detector_area_exited(area):
	all_interactions[0].exit()
	all_interactions.erase(area)
		
func interact():
	if all_interactions:
		is_interacting = true;
		var curr_interaction = all_interactions[0]
		await curr_interaction.interact(inventory)
		is_interacting = false;

#ANIMATION
###########################################
func update_animation(input_axis):
	if input_axis != 0:
		#animated_sprite_2d.flip_h = (input_axis < 0)
		for sprite in character.sprites.get_children():
			sprite.flip_h = (input_axis < 0)
	if !attacking and !shooting and !is_hit:
		if input_axis != 0:
			#animated_sprite_2d.flip_h = (input_axis < 0)
			for sprite in character.sprites.get_children():
				sprite.flip_h = (input_axis < 0)
			#animated_sprite_2d.play("run")
			character.animation_player.play("walk")
		else: 
			#animated_sprite_2d.play("idle")
			character.animation_player.play("idle")
		if not is_on_floor():
			#animated_sprite_2d.play("jump")
			character.animation_player.play("jump")

func _on_animated_sprite_2d_animation_finished():
	if animated_sprite_2d.get_animation() == "final_hit":
		reset()
	if animated_sprite_2d.get_animation() == "meleeAttack2" or animated_sprite_2d.get_animation() == "rangedAttack" or animated_sprite_2d.get_animation() == "hit" or animated_sprite_2d.get_animation() == "final_hit":
		attacking = false
		shooting = false
		has_hit = false
		is_hit = false

func _on_animated_sprite_2d_frame_changed():
	if animated_sprite_2d.get_animation() == "meleeAttack2":
		melee()
	if animated_sprite_2d.get_animation() == 'rangedAttack' and animated_sprite_2d.get_frame() == 1:
		fire()
