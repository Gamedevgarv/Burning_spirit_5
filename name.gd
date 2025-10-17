extends Control




func _on_fade_anim_animation_finished(anim_name):
	get_tree().change_scene_to_file("res://main_menu.tscn")
