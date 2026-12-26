extends CharacterBody2D
class_name boss

var health = 20 #final health should be 500-700

@onready var boss_bullet = preload("res://boss_bullet.tscn")
var spawnpoint_count = 4
var radius = 100
var rotate_speed = 100
@onready var rotater = $rotater



func _ready() -> void:
	
	global_position = Vector2(450, 300)
	
	var step = 2 * PI / spawnpoint_count
	for i in range(spawnpoint_count):
		var spawnpoint = Node2D.new()
		var pos = Vector2(radius, 0).rotated(step * i)
		spawnpoint.position = pos
		spawnpoint.rotation = pos.angle()
		rotater.add_child(spawnpoint)
		


func _process(delta: float) -> void:
	var new_rotation = rotater.rotation_degrees + rotate_speed * delta 
	rotater.rotation_degrees = fmod(new_rotation, 360)
	
	#for s in rotater.get_children():
			#var bullet_spawn = boss_bullet.instantiate()
			#get_parent().add_child(bullet_spawn)
			#bullet_spawn.position = s.global_position
			#bullet_spawn.rotation = s.global_rotation

func _on_timer_timeout() -> void:
	for s in rotater.get_children():
			var bullet_spawn = boss_bullet.instantiate()
			get_parent().add_child(bullet_spawn)
			bullet_spawn.position = s.global_position
			bullet_spawn.rotation = s.global_rotation

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area is player_bullet:
		health -= 1
		game.player_energy += 1
	if area is ult_bullet:
		health -= 5
	if area is sac_bullet:
		health -= 5
	if health <= 0:
		health = 0
	if health == 0:
		queue_free()
