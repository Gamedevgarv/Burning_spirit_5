extends Control

@onready var btn_big = $btn_big
@onready var ui_click = $ui_click
@onready var btn_press = $btn_press

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_main_menu_mouse_entered():
	btn_big.play("big")
	ui_click.play()


func _on_main_menu_2_mouse_entered():
	btn_big.play("quit_big")
	ui_click.play()

func _on_main_menu_mouse_exited():
	btn_big.play_backwards("big")


func _on_main_menu_2_mouse_exited():
	btn_big.play_backwards("quit_big")


func _on_main_menu_2_pressed():
	get_tree().quit()
	


func _on_main_menu_pressed():
	btn_big.play("fade")
	btn_press.play()


func _on_btn_big_animation_finished(anim_name):
	if anim_name == "fade":
		get_tree().change_scene_to_file("res://main_menu.tscn")
