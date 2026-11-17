extends Node2D

var item_masuk_count: int = 0
var target_item: int = 3 # Piring, Piring2, sendok

func masukkan_item_ke_wastafel() -> void:
	item_masuk_count += 1
	print("Item masuk wastafel: ", item_masuk_count, " / ", target_item)
	
	if item_masuk_count >= target_item:
		print("Task Cuci Piring Selesai!")
		if GameManager:
			GameManager.selesaikan_cuci_piring()
