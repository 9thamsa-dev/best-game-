extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

var speed = 0
var direction = Vector2.UP

func _physics_process(delta):
	position += speed * direction * delta
	if Input.is_action_pressed("z"):
		speed = 500
