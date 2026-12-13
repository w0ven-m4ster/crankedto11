extends Node2D


func _on_ofarearaa_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.crankable = false
		body.is_cranked = false
