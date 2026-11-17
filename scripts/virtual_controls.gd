extends CanvasLayer

func _ready() -> void:
	# Cek apakah game berjalan di perangkat mobile (Android/iOS)
	if OS.has_feature("mobile"):
		show() # Tampilkan tombol HP
	else:
		hide() # Sembunyikan tombol di Laptop/PC
