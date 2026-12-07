extends Path2D

signal change_apple(apple: Path2D)

@onready var path_follow :PathFollow2D= $PathFollow2D
var speed = randf_range(0.1,0.5)

func _physics_process(delta):
	path_follow.progress_ratio += speed*delta
	
func stop():
	speed = 0
	
func change_position():
	emit_signal("change_apple", self)
	
func start():
	speed = randf_range(0.1,0.5)
	
func start_position():
	path_follow.progress_ratio = 0
	
func set_double_position() -> void:
	self.global_position = Vector2(-69, 69)
