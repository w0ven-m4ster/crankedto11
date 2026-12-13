extends CharacterBody2D

#region variables

@export var gratiy = 8
@export var speed : int = 150
@export var jump_force = 300
@export var crank_regen_speed : float = 1.0
var is_cranked: bool = false
var crank_time = 11
var is_dead : bool = false
var crankable : bool = false
var can_glide: bool = false
var facing = 1.0
var is_gliding = false
var is_moving = false
var is_winned = false


#endregion variables

func _ready() -> void:
	$bodyhitbox/Sprite2D/playeanim.play("IDLE")
	$Camera2D/overheated.hide()
	$Camera2D/win.hide()

func _physics_process(delta: float):
	
	if is_winned:
		$Camera2D/win.show()
		is_moving = false
	
	
	
	
	
	if Input.is_action_just_pressed("suicide"):
		can_glide = true
		crankable = true
	
	if !velocity.x == 0 && !is_cranked:
		$bodyhitbox/Sprite2D/playeanim.play("walk")
		if is_gliding:
			$bodyhitbox/Sprite2D/playeanim.play("flying")
	elif !velocity.x == 0 && is_cranked:
		$bodyhitbox/Sprite2D/playeanim.play("running")
		if is_gliding:
			$bodyhitbox/Sprite2D/playeanim.play("flying")
	else:
		$bodyhitbox/Sprite2D/playeanim.play("IDLE")
		if is_gliding:
			$bodyhitbox/Sprite2D/playeanim.play("flying")
	
	if !is_dead:
	#region movement code
		
		
		var direction := 0
		
		if Input.is_action_pressed("left"):
			direction -= 1
			facing = -1.0

		if Input.is_action_pressed("right"):
			direction += 1
			facing = 1.0
		
		$bodyhitbox.scale.y = facing
		velocity.x = direction * speed
		
		if !is_on_floor():
			velocity.y += gratiy
			is_gliding = false
	
		if is_on_floor():
			if Input.is_action_just_pressed("jump"):
				velocity.y = -jump_force
		
		if !is_on_floor():
			if Input.is_action_pressed("glide"):
				if can_glide:
					velocity.y = 80
					if is_on_floor():
						is_gliding = false
					else:
						is_gliding = true
	
	
	#endregion movement code
	
	else:
		if !is_on_floor():
			velocity.y += gratiy
			velocity.x = 0
		await get_tree().create_timer(1.0).timeout
		get_tree().reload_current_scene()
		
	
	#region cranking code
	
	if is_cranked:
		$Camera2D/overheated.show()
	else:
		$Camera2D/overheated.hide()
	
	
	
	if crankable:
		if is_cranked:
			crank_time -= delta
			
		else:
			crank_time += crank_regen_speed * delta
		
		crank_time = clampf(crank_time, 0.0, 11.0)
		
		if crank_time <= 0.0:
			get_tree().reload_current_scene()
			return
	
		if !is_cranked:
			if Input.is_action_just_pressed("crank"):
				is_cranked = true
				speed = 250
				jump_force = 400
				gratiy = 10
				await get_tree().create_timer(1.0).timeout
		
		if is_cranked:
			if Input.is_action_just_pressed("crank"):
				is_cranked = false
				speed = 150
				jump_force = 300
				gratiy = 8
				await get_tree().create_timer(1.0).timeout
	
	 #endregion
	
	
	move_and_slide()
