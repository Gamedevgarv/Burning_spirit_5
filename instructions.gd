extends Control

@onready var big = $big
@onready var page_2 = $page_2
@onready var page_3 = $page_3
@onready var page_4 = $page_4
@onready var page_5 = $page_5
@onready var page_6 = $page_6
@onready var page_7 = $page_7
@onready var page_8 = $page_8
@onready var page_1 = $page_1
@onready var next = $next
@onready var ui_click = $ui_click
@onready var btn_press = $btn_press


var page = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func _physics_process(delta):
	if page >= 8:
		page = 0

func _on_next_mouse_entered():
	big.play("btn_big")
	ui_click.play()


func _on_next_mouse_exited():
	big.play_backwards("btn_big")


func _on_next_pressed():
	page += 1
	if page == 1:
		next.text = "NEXT"
		page_2.show()
		page_1.hide()
		page_8.hide()
		btn_press.play()
	if page == 2:
		page_2.hide()
		page_3.show()
		btn_press.play()
	if page == 3:
		page_3.hide()
		page_4.show()
		btn_press.play()
	if page == 4:
		page_4.hide()
		page_5.show()
		btn_press.play()
	if page == 5:
		page_5.hide()
		page_6.show()
	if page == 6:
		page_6.hide()
		page_7.show()
		btn_press.play()
	if page == 7:
		page_7.hide()
		page_8.show()
		next.text = "Back"
		btn_press.play()
	if page >= 8:
		hide()
