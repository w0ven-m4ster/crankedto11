extends CharacterBody2D

@export var gratiy = 5
@export var speed : int = 150
@export var jump_force = 200
@export var crank_regen_speed : float = 1.0
var is_cranked: bool = false
var crank_time = 11
var is_dead : bool = false

func _physics_process(delta: float):
	
	
	if Input.is_action_just_pressed("suicide"):
		is_dead = true
	
	if !is_dead:
	#region movement code
		
		var direction := 0
		
		if Input.is_action_pressed("left"):
			direction -= 1
		
		if Input.is_action_pressed("right"):
			direction += 1
		
		velocity.x = direction * speed
		
		if !is_on_floor():
			velocity.y += gratiy
		elif Input.is_action_just_pressed("jump"):
			velocity.y -= jump_force
	
	#endregion movement code
	
	else:
		if !is_on_floor():
			velocity.y += gratiy
			velocity.x = 0
	
	
	#region cranking code
	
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
			jump_force = 399.99987
			gratiy = 10
			$Camera2D/indicator/AnimationPlayer.play("readyer cranked")
			await get_tree().create_timer(1.0).timeout
	
	if is_cranked:
		if Input.is_action_just_pressed("crank"):
			is_cranked = false
			speed = 150
			jump_force = 200
			gratiy = 5
			$Camera2D/indicator/AnimationPlayer.play("uncranked")
			await get_tree().create_timer(1.0).timeout
 	 #endregion
	
	
	move_and_slide()
