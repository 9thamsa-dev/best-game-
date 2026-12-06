extends CharacterBody2D

var health = 40 #final health should be 500-700

var theta: float = 0.0
@onready var boss_bullet = preload("res://boss_bullet.tscn")
@export_range(0, 2*PI)var rotation_change: float = 0.0
@export var spawnpoints: int = 4
@export_range(0, 2*PI)var step: float = 0.0
var coordinates: Vector2 = self.position
var speed = 300
var direction = Vector2.RIGHT

func _physics_process(delta: float) -> void:
	global_position = Vector2(450, 200)
	spawn_bullet(30)

func spawn_bullet(angle):
	theta = angle + rotation_change
	
	for number in range(spawnpoints):
		var x_component = sin(angle + step*number)
		var y_component = cos(angle + step*number)
		var boss_bullet_spawn = boss_bullet.instantiate()
		boss_bullet_spawn.direction = Vector2(x_component, y_component)
		boss_bullet_spawn.position = self.position
		boss_bullet_spawn.speed = speed
		get_parent().add_child(boss_bullet_spawn)

func _on_area_entered(area: Area2D) -> void:
	if area is player_bullet:
		health -= 1
	if health <= 0:
		health = 0
	if health == 0:
		queue_free()
