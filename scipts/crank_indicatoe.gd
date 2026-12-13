extends Node2D

@onready var player = get_tree().get_first_node_in_group("player")

func _ready():
	hide()
	$crank_indicato/crankanim.play("uncranked")

func _physics_process(delta: float):
	if player.crankable:
		show()
		if player.is_cranked:
			var time = roundi(player.crank_time)
			
			match time:
				11:
					$crank_indicato/crankanim.play("cranked")
				10:
					$crank_indicato/crankanim.play("2s")
				9:
					$crank_indicato/crankanim.play("3s")
				8:
					$crank_indicato/crankanim.play("4s")
				7:
					$crank_indicato/crankanim.play("5s")
				6:
					$crank_indicato/crankanim.play("6s")
				5:
					$crank_indicato/crankanim.play("7s")
				4:
					$crank_indicato/crankanim.play("8s")
				3:
					$crank_indicato/crankanim.play("9s")
				2:
					$crank_indicato/crankanim.play("10s")
				1, 0:
					$crank_indicato/crankanim.play("fullcrank'")
					
		else:
			var time = roundi(player.crank_time)
			
			match time:
				11:
					$crank_indicato/crankanim.play("uncranked")
				10:
					$crank_indicato/crankanim.play("r2")
				9:
					$crank_indicato/crankanim.play("r3")
				8:
					$crank_indicato/crankanim.play("r4")
				7:
					$crank_indicato/crankanim.play("r5")
				6:
					$crank_indicato/crankanim.play("r6")
				5:
					$crank_indicato/crankanim.play("r7")
				4:
					$crank_indicato/crankanim.play("r8")
				3:
					$crank_indicato/crankanim.play("r9")
				2:
					$crank_indicato/crankanim.play("r10")
				1, 0:
					$crank_indicato/crankanim.play("rfullcrank")
					
	else:
		hide()
