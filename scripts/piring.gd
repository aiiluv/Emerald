extends Area2D

var is_dragging: bool = false
var ukuran_asli: Vector2 = Vector2.ONE
var posisi_asli: Vector2
var sudah_masuk: bool = false

@onready var manager_piring = get_tree().current_scene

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
		lepas_item()

func lepas_item():
	if not is_dragging:
		return
	is_dragging = false
	scale = ukuran_asli
	
	# Cek apakah bersentuhan dengan node Wastafel saat dilepas
	var overlapping_areas = get_overlapping_areas()
	var masuk_wastafel = false
	
	for area in overlapping_areas:
		# Sesuaikan dengan nama node wastafel di panel Scene kamu
		if area.name == "Wastafel":
			masuk_wastafel = true
			break
			
	if masuk_wastafel:
		sudah_masuk = true
		visible = false
		input_pickable = false
		manager_piring.masukkan_item_ke_wastafel()
		print(name, " masuk wastafel dan menghilang!")
		return

	# Jika dilepas di luar, kembalikan ke posisi awal
	global_position = posisi_asli
	print(name, " dilepas di luar area.")
