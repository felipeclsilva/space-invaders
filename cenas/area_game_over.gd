extends Area2D


func _on_area_entered(area):
	if area.is_in_group("misseis"):
		get_tree().call_deferred("change_scene_to_file", "res://cenas/gamer_over.tscn")
