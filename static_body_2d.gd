extends StaticBody2D

@export var dir = Vector2(0,-6)
func _physics_process(delta: float) -> void:
	var collision = move_and_collide(dir)
	#if collision:
		#print('dupa zbita')
