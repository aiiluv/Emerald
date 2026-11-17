extends CanvasLayer

@onready var panel = $PanelContainer
@onready var toggle_btn = $"PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/Toggle btn"
@onready var task_container = $PanelContainer/MarginContainer/VBoxContainer/TaskList

var is_open : bool = true
var panel_width: float = 250.0

func _ready() -> void:
	GameManager.task_updated.connect(update_task_list)
	toggle_btn.pressed.connect(_on_toggle_btn_pressed)
	update_task_list()

func _on_toggle_btn_pressed() -> void:
	is_open = !is_open
	var tween = create_tween()
	if is_open:
		tween.tween_property(panel, "position:x", 0.0, 0.3).set_trans(Tween.TRANS_SINE)
		toggle_btn.text = "<"
	else:
		tween.tween_property(panel, "position:x", -(panel_width - 40), 0.3).set_trans(Tween.TRANS_SINE)
		toggle_btn.text = ">"

func update_task_list():
	for child in task_container.get_children():
		child.queue_free()
	
	if not GameManager.tugas_sapu_selesai:
		_tambah_teks_task("- Sapu Kamar [ ]")
	else:
		_tambah_teks_task("- Sapu Kamar [v]")
		
	if not GameManager.tugas_cuci_piring_selesai:
		_tambah_teks_task("- Cuci Piring [ ]")
	else:
		_tambah_teks_task("- Cuci Piring [v]")
		
	if not GameManager.tugas_cuci_baju_selesai:
		_tambah_teks_task("- Cuci Baju [ ]")
	else:
		_tambah_teks_task("- Cuci Baju [v]")

	if GameManager.tugas_sapu_selesai and GameManager.tugas_cuci_piring_selesai and GameManager.tugas_cuci_baju_selesai:
		_tambah_teks_task("Semua tugas selesai!")

func _tambah_teks_task(teks: String):
	var label = Label.new()
	label.text = teks
	task_container.add_child(label)
