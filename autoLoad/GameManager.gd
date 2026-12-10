extends Node

signal task_updated

# Status semua tugas
var tugas_sapu_selesai: bool = false
var tugas_cuci_piring_selesai: bool = false
var tugas_cuci_baju_selesai: bool = false

# Cukup kamar_tidur saja
var sapu_done = {
	"kamar_tidur": false
}

func selesaikan_sapu() -> void:
	tugas_sapu_selesai = true
	emit_signal("task_updated")
	cek_semua_tugas_selesai()

func selesaikan_cuci_piring() -> void:
	tugas_cuci_piring_selesai = true
	emit_signal("task_updated")
	cek_semua_tugas_selesai()

func selesaikan_cuci_baju() -> void:
	tugas_cuci_baju_selesai = true
	emit_signal("task_updated")
	cek_semua_tugas_selesai()
	
func kerjakan_sapu(room_name: String) -> void:
	var formatted_name = room_name.to_lower().strip_edges().replace(" ", "_")
	
	if sapu_done.has(formatted_name):
		sapu_done[formatted_name] = true
		print("Manager mencatat ruangan bersih: ", formatted_name)
		
	# Karena cuma ada kamar tidur, kalau sudah dibersihkan langsung set true
	if sapu_done["kamar_tidur"]:
		tugas_sapu_selesai = true
		
	emit_signal("task_updated")
	cek_semua_tugas_selesai()

func cek_semua_tugas_selesai() -> void:
	if tugas_sapu_selesai and tugas_cuci_piring_selesai and tugas_cuci_baju_selesai:
		print("Semua tugas selesai! Memulai dialog...")
		get_tree().change_scene_to_file("res://true-scenes/main.tscn")
		Dialogic.start("timeline5")

func _ready() -> void:
	# Menghubungkan sinyal custom dari Dialogic
	Dialogic.signal_event.connect(_on_dialogic_signal)

func _on_dialogic_signal(argument: String) -> void:
	if argument == "game_selesai":
		print("Dialog selesai, berpindah ke scene penutup...")
		
		# Pindah scene ke end.tscn (sesuaikan path file .tscn kamu jika berbeda)
		get_tree().change_scene_to_file("res://true-scenes/ending.tscn")
