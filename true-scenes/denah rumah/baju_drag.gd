extends Area2D

var is_dragging: bool = false
var ukuran_asli: Vector2 = Vector2.ONE
var posisi_asli: Vector2
var sudah_masuk: bool = false

@onready var kamar_mandi = get_tree().current_scene

func _ready() -> void:
	input_pickable = true
	ukuran_asli = scale
	posisi_asli = global_position

func _input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if sudah_masuk or not visible:
		return
		
	if (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed) or \
	   (event is InputEventScreenTouch and event.pressed):
		is_dragging = true
		scale = ukuran_asli * 1.1

func _input(event: InputEvent) -> void:
	if not is_dragging or sudah_masuk:
		return
		
	if event is InputEventMouseMotion or event is InputEventScreenDrag:
		global_position = get_global_mouse_position()

	if (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed) or \
	   (event is InputEventScreenTouch and not event.pressed):
		lepas_baju()

func lepas_baju():
	if not is_dragging:
		return
	is_dragging = false
	scale = ukuran_asli
	
	# Cek apakah area baju bersentuhan dengan washing machine saat dilepas
	var overlapping_areas = get_overlapping_areas()
	var masuk_mesin = false
	
	for area in overlapping_areas:
		if area.name == "washing machine":
			masuk_mesin = true
			break
			
	if masuk_mesin:
		sudah_masuk = true
		visible = false
		input_pickable = false
		kamar_mandi.masukkan_baju_ke_mesin()
		print("Baju masuk mesin dan menghilang!")
		return

	# Jika dilepas di luar mesin cuci, kembalikan ke posisi awal
	global_position = posisi_asli
	print("Baju dilepas di luar area.")
