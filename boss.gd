extends CharacterBody2D
class_name boss

var health = 40 #final health should be 500-700

@onready var boss_bullet = preload("res://boss_bullet.tscn")
var spawnpoint_count = 4
var radius = 100
var rotate_speed = 100
@onready var rotater = $rotater

func _process(delta: float) -> void:
	
	global_position = Vector2(450, 300)
	
	var step = 2 * PI / spawnpoint_count
	
	for i in range(spawnpoint_count):
		var spawnpoint = Node2D.new()
		var pos = Vector2(radius, 0).rotated(step * i)
		spawnpoint.position = pos
		spawnpoint.rotation = pos.angle()
		rotater.add_child(spawnpoint)
		
		var new_rotation = rotater.rotation_degrees + rotate_speed * delta 
		rotater.rotation_degrees = fmod(new_rotation, 360)
	
	for s in rotater.get_children():
		var cooldown_time = 0.1
		var cooldown_timer = 0.0
		cooldown_timer = max(0.0, cooldown_timer - delta)
		if cooldown_timer == 0.0:
			var bullet_spawn = boss_bullet.instantiate()
			get_parent().add_child(bullet_spawn)
			bullet_spawn.position = s.global_position
			bullet_spawn.rotation = s.global_rotation
			cooldown_timer = cooldown_time


func _on_area_entered(area: Area2D) -> void:
	if area is player_bullet:
		health -= 1
	if health <= 0:
		health = 0
	if health == 0:
		queue_free()
