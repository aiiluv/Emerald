extends Area2D

@export var room_id: String = "kamar_tidur" # ID ruangan ini di GameManager

var is_dragging: bool = false
var timer_sapu: float = 0.0
var durasi_target: float = 3.0 # Diubah jadi 3 detik
var sudah_selesai: bool = false

func _ready() -> void:
	input_pickable = true
	# Cek apakah ruangan ini sudah pernah disapu sebelumnya
	if GameManager.sapu_done[room_id]:
		sudah_selesai = true
		modulate.a = 0.5 # Agak transparan kalau sudah selesai

func _input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if sudah_selesai:
		return
		
	# Deteksi klik mouse atau sentuhan jari HP pada sapu
	if (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT) or event is InputEventScreenTouch:
		if event.pressed:
			is_dragging = true
			scale = Vector2(0.7, 0.7) # Efek sedikit membesar saat dipegang
		else:
			is_dragging = false
			scale = Vector2(0.7, 0.7)
			timer_sapu = 0.0 # Reset timer kalau jari/mouse dilepas sebelum 3 detik

func _input(event: InputEvent) -> void:
	if sudah_selesai:
		return
		
	# Lepas drag jika mouse/jari di-release di luar area
	if (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed) or \
	   (event is InputEventScreenTouch and not event.pressed):
		is_dragging = false
		scale = Vector2(0.7, 0.7)
		timer_sapu = 0.0

	# Menggeser posisi sapu mengikuti kursor mouse atau sentuhan jari HP
	if is_dragging and (event is InputEventMouseMotion or event is InputEventScreenDrag):
		global_position = get_global_mouse_position()

func _process(delta: float) -> void:
	if sudah_selesai:
		return
		
	# Jika sapu sedang di-drag/digeser, hitung waktunya
	if is_dragging:
		timer_sapu += delta
		print("Sedang menyapu... ", snapped(timer_sapu, 0.1), " detik")
		
		# Jika sudah mencapai 3 detik terus menerus digeser
		if timer_sapu >= durasi_target:
			sudah_selesai = true
			is_dragging = false
			scale = Vector2(1.0, 1.0)
			
			# Panggil GameManager untuk mengubah status ruangan jadi true
			GameManager.kerjakan_sapu(room_id)
			
			# Efek visual selesai
			modulate.a = 0.5
			print("Menyapu Kamar Tidur Selesai!")
