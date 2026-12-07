extends Node2D

func _on_rackarea_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("dead")
		await get_tree().create_timer(1.0).timeout
		get_tree().reload_current_scene()
