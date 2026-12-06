extends Area2D

var speed = 300
var direction = Vector2.RIGHT

func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	position = speed * direction * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
