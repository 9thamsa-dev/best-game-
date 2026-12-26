extends Area2D

class_name player_bullet

var speed = 500
var direction = Vector2.UP

func _physics_process(delta):
	position += speed * direction * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body is boss:
		queue_free()
