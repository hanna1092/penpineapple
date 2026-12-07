class_name Pen
extends StaticBody2D

signal count_points(apple_body : AppleBody, shape : CollisionShape2D)
signal apple_position(apple_body : AppleBody)
signal change_score()
signal start_round()
signal game_over()

@export var dir : Vector2 = Vector2(0,-1)
var apple_body : StaticBody2D
var shape : CollisionShape2D
var start_position
var speed = 0


func _ready():
	emit_signal('start_round')
	start_position = get_position()
	
func _physics_process(delta: float) -> void:
	var collision :KinematicCollision2D = move_and_collide(dir*speed)
	if collision:
		apple_body = collision.get_collider()
		shape = collision.get_collider_shape()
		emit_signal('count_points', apple_body, shape)
		emit_signal('apple_position', apple_body)
		set_position(start_position) 
		if apple_body.has_method("get_apple_body_parent"):
			emit_signal('start_round')
		speed = 0
	check()

func _input(event):
	if Input.is_action_just_pressed('Leć Głuptok'):
		speed = 6
		
func check():
	if global_position.y < -150:
		pen_reset()	
		

func pen_reset() -> void:
	speed = 0
	set_position(start_position)
	emit_signal('change_score')
	emit_signal('game_over')
		

		
