extends CharacterBody2D
class_name player

const SPEED = 300.0

@onready var bullet = preload("res://player_bullet.tscn")
var cooldown_time = 0.1
var cooldown_timer = 0.0

func _ready() -> void:
	position = Vector2(450, 750)

func _physics_process(delta):
	
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * SPEED
	move_and_slide()
	cooldown_timer = max(0.0, cooldown_timer - delta)
	
	if Input.is_action_pressed("z") and cooldown_timer == 0.0: 
		shoot()
		cooldown_timer = cooldown_time 

func shoot():
	var bullet_spawn = bullet.instantiate()
	get_parent().add_child(bullet_spawn)
	bullet_spawn.global_position = global_position
