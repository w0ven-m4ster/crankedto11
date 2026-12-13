extends Node2D

func _on_breadarea_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.is_winned = true
