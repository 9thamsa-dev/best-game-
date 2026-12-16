extends Area2D

class_name player_bullet

var speed = 500
var direction = Vector2.UP

func _physics_process(delta):
	position += speed * direction * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area is boss_area:
		queue_free()
