extends Node2D

@export var minigame_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Dialogic.paused = false
	Dialogic.signal_event.connect(_on_dialogic_signal) #menghubungkan signal dr dialogic
	
	if Dialogic.current_timeline == null:
		Dialogic.start("timeline1")
	
	#check apakah player sudah selesai beres2
	elif Global.mulai_game:
		Global.mulai_game = false
		Dialogic.start("timeline6")
		

func _on_dialogic_signal(argument: String):
	print("Sinyal diterima dari Dialogic dengan argumen: ", argument)
	
	if argument == "mulai_game":
		print("Berpindah ke denah rumah")
		Dialogic.clear() # Membersihkan sesi dialogic
		Global.current_scene_path = "res://true-scenes/denah rumah/house.tscn"
		#simpan scene sekarang ke slot save aktif dialogic
		Dialogic.Save.save_file("default", "current_scene.txt", Global.current_scene_path)
		get_tree().change_scene_to_file(Global.current_scene_path)
