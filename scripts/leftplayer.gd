extends CharacterBody2D


func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("leftup"):
		position.y -= get_parent().PLAYERSPEED * delta
	
	elif Input.is_action_pressed("leftdown"):
		position.y += get_parent().PLAYERSPEED * delta

	move_and_slide()
