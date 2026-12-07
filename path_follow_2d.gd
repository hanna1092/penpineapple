extends Path2D
@onready var path_follow : PathFollow2D = $PathFollow2D
var speed = 100

func _proceess(delta):
	path_follow.progress_ratio+=delta*speed
	print(path_follow.progress_ratio)
