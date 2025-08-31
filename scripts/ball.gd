extends CharacterBody2D


var STARTSPEED : int = 300
var ACCEL : int = 50
var SPEED : int
var DIR : Vector2


func newball():
	position.x = 1000 /2
	position.y = randi_range(100, 400)


func newballmove():
	DIR = newdirection()
	SPEED = STARTSPEED


func _physics_process(delta: float) -> void:
	var collision = move_and_collide(DIR * SPEED * delta)
	var collider
	if collision:
		collider = collision.get_collider()
		if collider == $"../leftplayer" or collider == $"../rightplayer":
			SPEED += ACCEL
			DIR = DIR.bounce(collision.get_normal())
			print(SPEED)
		else:
			DIR.y *= -1
			#DIR = DIR.bounce(collision.get_normal())


func newdirection():
	var new_dir : Vector2
	new_dir.x = [-3, 3].pick_random()
	new_dir.y = randi_range(-3, 3)
	return new_dir.normalized()
