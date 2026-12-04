extends Area2D

var health = 10

func _on_area_entered(area: Area2D) -> void:
	health -= 1
	if health <= 0:
		health = 0
	if health == 0:
		queue_free()
