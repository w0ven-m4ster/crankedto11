extends Node2D


func _on_buttonarea_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		for repeat in range(5):
			print("aaaaaaaaaaaaaaa")
