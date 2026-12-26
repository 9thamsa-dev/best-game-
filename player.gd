extends CharacterBody2D
class_name player

var SPEED = 300.0
var health = 30
@onready var bullet = preload("res://player_bullet.tscn")
@onready var ult_bullet = preload("res://ult_bullet.tscn")
@onready var sac_bullet = preload("res://sac_bullet.tscn")
var cooldown_time = 0.1
var cooldown_timer = 0.0

func _ready() -> void:
	position = Vector2(450, 750)

func _physics_process(delta):
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * SPEED
	move_and_slide()
	cooldown_timer = max(0.0, cooldown_timer - delta)
	
	print(health)
	
	if health <= 0:
			queue_free()
	if health > 30:
		health = 30
	
	if Input.is_action_pressed("z") and cooldown_timer == 0.0: 
		shoot()
		cooldown_timer = cooldown_time 
		
	if Input.is_action_just_pressed("x"):
		if game.player_energy == 10:
			var ult_bullet_spawn = ult_bullet.instantiate()
			get_parent().add_child(ult_bullet_spawn)
			ult_bullet_spawn.global_position = global_position
			game.player_energy = 0
		else:
			var sac_bullet_spawn = sac_bullet.instantiate()
			get_parent().add_child(sac_bullet_spawn)
			sac_bullet_spawn.global_position = global_position
			game.player_energy -= 2
			health -= 10
	
	if Input.is_action_just_pressed("c"):
		if game.player_energy == 10:
			health += 10
			game.player_energy = 0
			

func shoot():
	var bullet_spawn = bullet.instantiate()
	get_parent().add_child(bullet_spawn)
	bullet_spawn.global_position = global_position

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("boss_bullet"):
		health -= 1
		#area.queue_free()
