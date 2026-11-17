extends Button


func _on_pressed() -> void:
	Dialogic.paused = true
	var pause_scene = load("res://true-scenes/UI/pause_menu.tscn")
	var pause_instance = pause_scene.instantiate()
	add_child(pause_instance)
