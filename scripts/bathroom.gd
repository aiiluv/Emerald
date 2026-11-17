extends Node2D

@onready var laundry_btn = $CanvasLayer/LaundryPaper

# Referensi node Area2D baju
@onready var pants = $PantsPaper
@onready var shirt = $ShirtPaper
@onready var skirt = $SkirtPaper

var baju_masuk_count: int = 0
var target_baju: int = 3

func _ready() -> void:
	if laundry_btn:
		laundry_btn.pressed.connect(_on_laundry_paper_pressed)
	
	# Sembunyikan semua baju di awal game dan letakkan di keranjang (posisi awal)
	atur_baju(false)

func _on_laundry_paper_pressed() -> void:
	print("LaundryPaper diklik! Memunculkan baju...")
	atur_baju(true)

func atur_baju(status: bool) -> void:
	if pants:
		pants.visible = status
		pants.input_pickable = status
	if shirt:
		shirt.visible = status
		shirt.input_pickable = status
	if skirt:
		skirt.visible = status
		skirt.input_pickable = status

func masukkan_baju_ke_mesin() -> void:
	baju_masuk_count += 1
	print("Baju masuk mesin: ", baju_masuk_count, " / ", target_baju)
	
	if baju_masuk_count >= target_baju:
		print("Task Cuci Baju Selesai!")
		# Panggil fungsi global
		if GameManager:
			GameManager.selesaikan_cuci_baju()
