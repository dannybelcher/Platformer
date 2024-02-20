class_name Enemy extends CharacterBody2D

@onready var animated_sprite_2d = $AnimatedSprite2D
@export var max_health = 2.0
@export var current_health = 2.0
@export var current_damage = .25

@onready var health_bar = $HealthBar
@onready var ground_detector = $GroundDetector
@onready var ground_detector_2 = $GroundDetector2
@onready var weapon_hitbox = $WeaponHitbox


var is_hit = false
var is_dying = false;
var attacking = false
var shooting = false
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var speed = -60

func _ready():
	health_bar.value = 100

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
		
	if (not ground_detector.is_colliding() or not ground_detector_2.is_colliding()) and is_on_floor():
		flip()

	velocity.x = speed
	
	update_animation()
	
	if(not is_hit and not is_dying):
		move_and_slide()
		
	var overlapping_areas = weapon_hitbox.get_overlapping_areas()
		
	for area in overlapping_areas:
		if area.get_parent() is Player and not is_dying:
			area.get_parent().hit(current_damage)
	
func update_health(damage):
	current_health -= damage
	health_bar.value = (current_health/max_health) * 100
	
func hit(damage):
	if !is_hit:
		is_hit = true
		animated_sprite_2d.play("hit")
		update_health(damage)
		if(current_health <= 0):
			die()
			
func die():
	if !is_dying:
		speed = 0;
		is_dying = true
		animated_sprite_2d.play("final_hit")
	
func flip():
	animated_sprite_2d.flip_h = !animated_sprite_2d.flip_h
	speed *= -1

func update_animation():
	if !attacking and !shooting and !is_hit and abs(speed) > 0:
		animated_sprite_2d.play("run")

func _on_animated_sprite_2d_animation_finished():
	if animated_sprite_2d.get_animation() == "hit":
		is_hit = false
	if animated_sprite_2d.get_animation() == "final_hit":
		is_dying = false;
		queue_free()
	
