extends Control

@onready var animation_player = $AnimationPlayer
@onready var ui_click = $ui_click
@onready var btn_press = $btn_press
@onready var credits_2 = $credits2
@onready var back = $Back

var credits_showing = false

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_button_mouse_entered():
	if credits_showing == false:
		animation_player.play("big")
		ui_click.play()

func _on_button_mouse_exited():
	animation_player.play_backwards("big")


func _on_credits_mouse_entered():
	if credits_showing == false:
		animation_player.play("big_credits")
		ui_click.play()

func _on_credits_mouse_exited():
	animation_player.play_backwards("big_credits")


func _on_quit_mouse_entered():
	if credits_showing == false:
		animation_player.play("quit_big")
		ui_click.play()

func _on_quit_mouse_exited():
	animation_player.play_backwards("quit_big")


func _on_quit_pressed():
	if credits_showing == false:
		btn_press.play()
		get_tree().quit()


func _on_start_pressed():
	if credits_showing == false:
		btn_press.play()
		animation_player.play("fade_change_scene")


func _on_animation_player_animation_finished(anim_name):
	if anim_name == "fade_change_scene":
		get_tree().change_scene_to_file("res://main.tscn")


func _on_back_pressed():
	credits_showing = false
	credits_2.hide()
	back.hide()


func _on_credits_pressed():
	credits_showing = true
	credits_2.show()
	back.show()
