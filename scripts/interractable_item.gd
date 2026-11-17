extends Area2D


@export_enum("bersihkan", "ambil_pel", "cuci_piring", "pindah_scene")var action_type : String
@export var room_id: String = ""
@export_file("*.tscn") var target_scene: String = ""
@export var custom_texture: Texture2D #buat ganti2 object

func _ready() -> void:
	input_event.connect(_on_input_event)
	GameManager.task_updated.connect(_update_visual)
	
	#jika custom_texture diisi di inspector, ubah gambar sprite
	if custom_texture and has_node("Sprite2D"):
		$Sprite2D.texture = custom_texture
	_update_visual()
	
func _on_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		jalankan_aksi()
		
func jalankan_aksi():
	match action_type:
		"bersihkan":
			GameManager.kerjakan_ruangan(room_id)
		"ambil_pel":
			if GameManager.is_all_sapu_done():
				GameManager.ambil_pel()
		"ke_cuci_piring":
			if GameManager.is_all_pell_done():
				get_tree().change_scene_to_file("res://true-scenes/games/cuci_piring.tscn")
		"pindah_scene":
			if target_scene != "":
				get_tree().change_scene_to_file(target_scene)
		"cuci_piring":
			#Hapus piring saat di klik
			queue_free()
			#kasih tau gameManager apakah semua piring sudah habis
			GameManager.selesaikan_cuci_piring()
				
func _update_visual():
	if action_type == "bersihkan" and room_id != "":
		if not GameManager.sapu_done[room_id]:
			visible = true
			modulate = Color(1,1,1,1)
		elif GameManager.is_all_sapu_done() and not GameManager.pel_done[room_id]:
			visible = true
			modulate = Color(0.6, 0.8, 1.0)
		else:
			visible = false
			
	elif action_type == "ambil_pel":
		visible = not GameManager.bawa_ember_pel
