extends Node2D

var score = [0, 0]
var PLAYERSPEED : int = 300
var viewportsize = Vector2(1000, 500)


func _draw() -> void:
	var line_start = Vector2(viewportsize.x / 2, 0)
	var line_end = Vector2(viewportsize.x / 2, viewportsize.y)
	draw_dashed_line(line_start, line_end, Color(0, 255, 0), 1.0, 12.0, false)


func _ready() -> void:
	$ball.newball()
	$balltimer.start()


func _on_balltimer_timeout() -> void:
	pass
	$ball.newballmove()


func _on_leftscore_body_entered(body: Node2D) -> void:
	print(str("leftscore entered"))
	score[1] += 1
	$HUD/P2score.text = str(score[1])
	$ball.DIR = Vector2(0, 0)
	$ball.newball()
	$balltimer.start()


func _on_rightscore_body_entered(body: Node2D) -> void:
	print(str("rightscore entered"))
	score[0] += 1
	$HUD/P1score.text = str(score[0])
	# reset velocity
	$ball.DIR = Vector2(0, 0)
	$ball.newball()
	# start after pause
	$balltimer.start()
