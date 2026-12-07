extends Node2D

var pen = preload("res://pen.tscn")
var pen2
var apple = preload("res://apple.tscn")
var apple2
var counter = 0
var counter2 = 0
var high_score = 0
var save_path = 'res://high_score.txt'
var choose_path

func _on_apple_change_apple(apple: Path2D) -> void:
	var y = randf_range(320, 150)
	apple.global_position.y = y

func set_score(score: int) -> void:
	$Score.text = str(score)
	
func best_score(best_score: int) -> void:
	$HighScore.text = str(best_score)
		
func save_high_score():
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	if file != null:
		file.store_string(str(high_score))
		file.close()
	
func read_high_score():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		if file != null:
			high_score = int(file.get_as_text())
			file.close()


func _on_pen_count_points(apple_body : StaticBody2D, shape : CollisionShape2D) -> void:
	#print(apple_body)
	if !apple_body.has_method("get_apple_body_parent"):
		game_end()
		return 	
	if counter2 < 2:
		apple_body.change_position()
		if shape.get_shape_name() == 'rectangle':
			counter += 2 
			counter2 += 1
		if shape.get_shape_name() == 'circle':
			counter += 1
			counter2 = 0
	else:
		counter += 4
	set_score(counter)
	apple_body.stop()
	#apple_body.start()


func _on_pen_apple_position(apple_body: StaticBody2D) -> void:
	if !apple_body.has_method("get_apple_body_parent"):
		game_end()
		return
	apple_body.start_position()
	apple_body.start()
	if apple2 != null:
		apple2.queue_free()
		pen2.queue_free()
		counter2 = 0


func _on_pen_change_score() -> void:
	read_high_score()
	if counter > high_score:
		high_score = counter
	save_high_score()
	counter=0
	set_score(counter)
	read_high_score()
	best_score(high_score)


func _on_pen_start_round() -> void:
	$HighScore.hide()
	$Button.hide()
	if counter2 < 2:
		choose_path = randi()%3
		if choose_path == 0: 
			$Apple.curve.clear_points()
			$Apple.curve.add_point(Vector2(196, 0))
			$Apple.curve.add_point(Vector2(194, 0))
			$Apple.curve.add_point(Vector2(403, 62))
			$Apple.curve.add_point(Vector2(599, 0))
			$Apple.curve.add_point(Vector2(403, -62))
			$Apple.curve.add_point(Vector2(191, 0))
		else:
			$Apple.curve.clear_points()
			$Apple.curve.add_point(Vector2(196, 0))
			$Apple.curve.add_point(Vector2(194, 0))
			$Apple.curve.add_point(Vector2(599, 0))
			$Apple.curve.add_point(Vector2(191, 0))
		$Apple.start()
			
	else: 
		apple2 = apple.instantiate()
		apple2.scale.y = -1
		apple2.global_position = Vector2(-69, 150)
		apple2.add_to_group("Apples")
		add_child(apple2)
		apple2.path_follow.progress_ratio = 0.5 
		$Apple.global_position.y = 400
		var speed = randf_range(0.1,0.5)
		$Apple.speed = speed
		apple2.speed = speed
		pen2 = pen.instantiate()
		pen2.scale.y = -1
		pen2.global_position = Vector2(327, 50)
		add_child(pen2)
		pen2.dir = Vector2(0,1)
		pen2.speed = 0

func game_end() -> void: 
	for child in get_children():
		if child is Pen:
			if child.name != "Pen":
				remove_child(child)
				child.queue_free()
			else:
				$Pen.pen_reset()


func _on_pen_game_over() -> void:                                   
	$HighScore.show()
	$Button.show()
	$Pen.queue_free()
	

func _on_button_pressed() -> void:
	get_tree().reload_current_scene()
