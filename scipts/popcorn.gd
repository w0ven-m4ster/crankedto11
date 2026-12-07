extends Node2D

@export var boost_height = 500

func _ready() -> void:
	$popcornarea/Sprite2D/popanim.play("kernel")


func _on_popcornarea_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and body.is_cranked:
		$popcornarea/Sprite2D/popanim.play("popcorn")
		$popcornarea/CollisionShape2D.set_deferred("disabled", true)
		body.velocity.y -= boost_height
		await get_tree().create_timer(0.8).timeout
		hide()
