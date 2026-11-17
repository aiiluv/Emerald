extends Control

func _on_pindah_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://true-scenes/denah rumah/denah2.tscn")

func _on_keluar_pressed() -> void:
	get_tree().change_scene_to_file("res://true-scenes/denah rumah/house.tscn")

func _on_kamar_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://true-scenes/denah rumah/bedroom.tscn")
