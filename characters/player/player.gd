class_name Player extends CharacterBody2D

enum state{ 
	walk, idle, jump, crawl, crouch, melee, range, magic, hit, die, climb, crouch_idle, climb_idle, swim, swim_idle
}

@export var movement_data : PlayerMovementData
@export var inventory: Inventory

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var coyote_jump_timer = $CoyoteJumpTimer
@onready var starting_position = global_position
@onready var weapon_hitbox = $WeaponHitbox
@onready var all_interactions = []
@onready var character = $Character
@onready var stamina_timer = $WaterHitbox/StaminaTimer

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var is_interacting = false

const secondary_jump_power = 0.8

var current_state = state.idle
	
func _physics_process(delta):
	if(not is_interacting):
		if Input.is_action_just_pressed("interact"):
			interact()
		if Input.is_action_just_pressed("meleeAttack"):
			character.attack_animation_player.play("attack_jab")
		apply_gravity(delta)
		handle_jump()
		var x_axis = Input.get_axis("move_left", "move_right")
		var y_axis = Input.get_axis("ui_up", "ui_down")
		apply_acceleration(x_axis, delta)
		apply_air_acceleration(x_axis, delta)
		apply_friction(x_axis, delta )
		apply_air_resistance(x_axis, delta)
		update_animation(x_axis, y_axis)
		var was_on_floor = is_on_floor()
		move_and_slide()
		var just_left_ledge = was_on_floor and not is_on_floor() and velocity.y >= 0
		if just_left_ledge:
			coyote_jump_timer.start()

#MOVEMENT
###########################################
func apply_gravity(delta):
	if not is_on_floor():
		if current_state == state.swim_idle or current_state == state.swim:
			velocity.y = clampf(velocity.y + (gravity * delta * movement_data.gravity_scale * .15), -movement_data.swim_speed, movement_data.swim_speed)
		else:
			velocity.y += gravity * delta * movement_data.gravity_scale
		
func handle_jump():
	if current_state == state.swim_idle or current_state == state.swim:
		if Input.is_action_just_pressed("jump"):
			velocity.y = movement_data.swim_jump_velocity
	else:
		if is_on_floor() or coyote_jump_timer.time_left > 0.0:
			if Input.is_action_just_pressed("jump"):
				velocity.y = movement_data.jump_velocity
		if not is_on_floor(): 
			if Input.is_action_just_released("jump") and velocity.y < movement_data.jump_velocity / movement_data.jump_velocity_modifier:
				velocity.y = movement_data.jump_velocity / movement_data.jump_velocity_modifier
		 
func apply_friction(x_axis, delta):
	if x_axis == 0 and is_on_floor():
		velocity.x = move_toward(velocity.x, 0, movement_data.friction * delta)
		
func apply_air_resistance(x_axis, delta):
	if x_axis == 0:
		velocity.x = move_toward(velocity.x, 0, movement_data.air_resistance * delta)
			
func apply_acceleration(x_axis, delta):
	var speed = 0
	if current_state == state.crawl:
		speed = movement_data.speed * movement_data.crawl_modifier
	else: 
		speed = movement_data.speed
	if x_axis != 0:
		velocity.x = move_toward(velocity.x, speed * x_axis, movement_data.acceleration * delta)

func apply_air_acceleration(x_axis, delta):
	if x_axis == 0:
		velocity.x - move_toward(velocity.x, movement_data.speed * x_axis, movement_data.air_acceleration * delta)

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
func update_animation(x_axis, y_axis):
	if x_axis != 0:
		for sprite in character.sprites.get_children():
			sprite.flip_h = (x_axis < 0)
		for sprite in character.attack_sprites.get_children():
			sprite.flip_h = (x_axis < 0)
	
	if current_state == state.swim_idle or current_state == state.swim:
		if x_axis != 0 or velocity.y < 0:
			character.animation_player.play("crawl")
			current_state = state.swim
		else: 
			character.animation_player.play("crouch_idle")
			current_state = state.swim_idle
	else:
		if is_on_floor():
			if x_axis != 0:
				if y_axis > 0:
					character.animation_player.play("crawl")
					current_state = state.crawl
				else:
					character.animation_player.play("walk")
					current_state = state.walk
			else: 
				if y_axis != 0:
					if y_axis > 0 and current_state != state.crouch:
						character.animation_player.play("crouch_idle")
						current_state = state.crouch
				else:
					character.animation_player.play("idle")
					current_state = state.idle
		if not is_on_floor() and current_state != state.jump:
			character.animation_player.play("jump")
			current_state = state.jump
		
func _on_water_hitbox_water_state_changed(in_water):
	if in_water:
		current_state = state.swim_idle
		stamina_timer.start()
	else:
		current_state = state.idle


func _on_stamina_timer_timeout():
	if current_state == state.swim_idle or current_state == state.swim:
		if PlayerStats.current_stamina > 0: 
			PlayerStats.add("stamina", -0.25)
		else: 
			PlayerStats.add("health", -1.0)
	else:
		PlayerStats.add("stamina", 0.25)
	
	stamina_timer.start()
	
	
