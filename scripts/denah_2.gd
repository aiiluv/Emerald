extends Control


func _on_toilet_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://true-scenes/denah rumah/bathroom.tscn")

func _on_dapur_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://true-scenes/denah rumah/kitchen.tscn")


func _on_keluar_pressed() -> void:
	get_tree().change_scene_to_file("res://true-scenes/denah rumah/denah.tscn")
