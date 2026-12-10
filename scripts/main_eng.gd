extends Node2D

@export var minigame_scene: PackedScene

#Path timeline
const Timeline_ID = "res://dialogic-timeline/timelines-ind/timeline1.dtl"
const Timeline_EN = "res://dialogic-timeline/timelines-eng/timeline1.dtl"

const Timeline6_ID = "res://dialogic-timeline/timelines-ind/timeline6.dtl"
const Timeline6_EN = "res://dialogic-timeline/timelines-eng/timeline6.dtl"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Dialogic.paused = false
	
	#connect signal
	if not Dialogic.signal_event.connect(_on_dialogic_signal):
		Dialogic.signal_event.connect(_on_dialogic_signal)
		
	var timeline_pertama = Timeline_ID
	var timeline_lanjutkan = Timeline6_ID
	
	#check bahasa yang dipilih
	if Global.bahasa == "en":
		timeline_pertama = Timeline_EN
		timeline_lanjutkan = Timeline6_EN
		
	#Play now
	print("Bahasa: ", Global.bahasa)
	print("Timeline: ", timeline_pertama)
		
	#check apakah player sudah selesai mini game
	if Global.mulai_game:
		Global.mulai_game = false
		Dialogic.start(timeline_lanjutkan)
	
	else:
		if Dialogic.timeline_exists(timeline_pertama):
			Dialogic.start(timeline_pertama)
		else:
			push_error("Timeline gak ketemu!")
		
func _on_dialogic_signal(argument: String):
	print("Sinyal diterima dari Dialogic dengan argumen: ", argument)
	
	if argument == "mulai_game":
		print("Berpindah ke denah rumah")
		Dialogic.clear() # Membersihkan sesi dialogic
		Global.current_scene_path = "res://true-scenes/denah rumah/house.tscn"
		#simpan scene sekarang ke slot save aktif dialogic
		Dialogic.Save.save_file("default", "current_scene.txt", Global.current_scene_path)
		get_tree().change_scene_to_file(Global.current_scene_path)
