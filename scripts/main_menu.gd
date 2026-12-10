extends Control


func _on_btn_load_pressed() -> void: #ini jadinya btn play
	Global.bahasa = "id"
	get_tree().change_scene_to_file("res://true-scenes/main.tscn") #Ubah main sesuai bahasa

func _on_btn_loadeng_pressed() -> void:
	Global.bahasa = "en"
	get_tree().change_scene_to_file("res://true-scenes/main-eng.tscn")
