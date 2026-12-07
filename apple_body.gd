class_name AppleBody
extends StaticBody2D

var apple_path : Path2D

func _ready() -> void:
	apple_path = get_apple_body_parent()

func get_apple_body_parent() -> Path2D:
	return get_parent().get_parent()

func stop():
	apple_path.stop()
	
func start():
	apple_path.start()
	
func start_position():
	apple_path.start_position()

func change_position():
	apple_path.change_position()
