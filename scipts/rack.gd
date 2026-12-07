extends Node2D

func _on_rackarea_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.is_dead = true
		await get_tree().create_timer(1.0).timeout
