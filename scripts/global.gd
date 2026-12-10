extends Node

var mulai_game: bool = false
var bahasa = "id"

#menyimpan scene aktif
var current_scene_path: String = "res://true-scenes/main.tscn"

#untuk mengulang scene terakhir saat di load
func load_saved_scene():
	if current_scene_path != "":
		get_tree().change_scene_to_file(current_scene_path)
