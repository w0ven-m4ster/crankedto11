extends Node2D


func _on_buttonarea_body_entered(body: Node2D) -> void:
	while body.is_in_group("player"):
		print("aaaaaaaaaaaaaaa")
