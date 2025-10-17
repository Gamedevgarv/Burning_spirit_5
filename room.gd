extends Node3D

@onready var light_flicker = $light_flicker

# Called when the node enters the scene tree for the first time.
func flicker_sound():
	light_flicker.play()
