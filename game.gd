extends Node2D

var player_energy = 0

func _process(delta: float) -> void:
	if player_energy >= 10:
		player_energy = 10
