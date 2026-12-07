extends Node2D

func _ready() -> void:
	$popcornarea/Sprite2D/popanim.play("kernel")


func _on_popcornarea_body_entered(body: Node2D) -> void:
	while body.is_in_group("player"):
		if body.is_cranked:
			$popcornarea/Sprite2D/popanim.play("popcorn")
