extends Area2D

@onready var kamar_mandi = get_parent()

func _ready() -> void:
	# Pastikan area ini siap menerima sentuhan area lain
	monitoring = true
