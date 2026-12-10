extends Node2D

@onready var player = get_tree().get_first_node_in_group("player")



func _physics_process(delta: float):
	if player.is_cranked:
		$crank_indicato/crankanim.play("readyer cranked")
	elif !player.is_cranked:
		$crank_indicato/crankanim.play("uncranked")
