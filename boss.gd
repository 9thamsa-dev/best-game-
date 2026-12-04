extends CharacterBody2D

var health = 10

func _on_area_2d_body_entered(body: Node2D) -> void:
	health -= 1
	hide()
	 
