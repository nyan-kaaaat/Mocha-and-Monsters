extends Control


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MainGame.tscn")

func _on_credits_button_pressed() -> void:
	$CreditsPanel.visible = !$CreditsPanel.visible
