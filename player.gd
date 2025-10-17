extends CharacterBody3D


const SPEED = 7
const JUMP_VELOCITY = 4.5

var sens: float = 0.003

var timer = 30
var fire_timer = 11
@onready var head = $Head
@onready var camera_3d = $Head/Camera3D
@onready var ray_cast_3d = $Head/Camera3D/RayCast3D
@onready var hand_pos =$Head/Camera3D/hand_pos
@onready var jerry_can_2 = $"../JerryCan2"
@onready var node_3d = $".."
@onready var collision_shape_3d = $"../JerryCan2/StaticBody3D/CollisionShape3D"
@onready var jerry_can_pour = $"../jerry_can_pour"
@onready var kerosene = $"../JerryCan2/GPUParticles3D"
@onready var jerry_can_ray = %jerry_can_ray
@onready var animation_player = $"../NavigationRegion3D/Node3D/AnimationPlayer"
@onready var progress_bar = $"../ProgressBar"
@onready var log_box_outline = $"../NavigationRegion3D/Node3D/fire_start/Cube_001/log_box_outline"
@onready var lever_outline = $"../NavigationRegion3D/Node3D/lever/Cube_001/lever_outline"
@onready var lever_anim = $"../lever_anim"
@onready var timer_label = $"../timer_label"
@onready var hand_log_par = $Head/Camera3D/hand_log_par
@onready var log_box_par = $"../log_box_par"
@onready var fire_timer_node = $"../fire_timer"
@onready var text_anim = $"../text_anim"
@onready var dialogue_bg = $"../dialogue_bg"
@onready var room_door_outline = $"../room_door/room_door_outline"
@onready var ems_btn_outline = $"../candle3/Sphere/ems_btn_outline"
@onready var fade = $"../fade"
@onready var sprite_3d = $"../Sprite3D"
@onready var monster_animation = $"../monster_animation"
@onready var torch = $Head/Camera3D/Torch
@onready var head_bob = $"../Head_bob"
@onready var footsteps = $footsteps
@onready var kerosene_sfx = $kerosene_sfx
@onready var door_sfx = $door_sfx
@onready var button_sfx = $button_sfx
@onready var monster_sight = $monster_sight
@onready var text_sfx = $text_sfx
@onready var label = $"../Label"
@onready var torch_btn_sfx = $torch_btn_sfx
@onready var fade_anim = $"../fade_anim"
@onready var node_2d = $"../Node2D"
@onready var camera_2d = $"../Camera2D"
@onready var jumpscare_audio = $"../jumpscare_audio"
@onready var cross_outline = $"../cross_1/cross_outline"
@onready var cross_1 = $Head/Camera3D/cross_1
@onready var cross_1_placed = $"../cross_1"
@onready var cross_2_outline = $"../cross_2/cross_2_outline"
@onready var cross_2 = $Head/Camera3D/cross_2
@onready var cross_2_placed = $"../cross_2"
@onready var light_anim = $"../light_anim"
@onready var monster_walk_anim = $"../monster/Sketchfab_Scene/monster_walk_anim"
@onready var burning = $"../burning"
@onready var intruction_paper_outline = $"../instruction_paper/intruction_paper_outline"
@onready var instructions = $"../instructions"
@onready var shift_btn_outline = $"../candle2/Sphere/shift_btn_outline"
@onready var cross_instruction_anim = $"../cross_instruction_anim"
@onready var monster = $"../monster"

var picked: bool = false
var picked_log: bool = false
var kerosene_filled: bool = false
var kept_log: bool = false
var can_open_log_box: bool = false
var can_start_fire_timer: bool = false
var ghost_spawned: int = 0
var can_enter_room: bool = false
var ems_pressed: bool = false
var can_press_ems: bool = false
var can_walk: bool = true
var darken: bool = false
var on: int = 0
var can_play_text_sfx: bool = false
var kill_monster: bool = false
var start_timer: bool = false
var shift_started: bool = false
var one_time_instruction: bool = true
func _ready():
	monster.hide()
	dialogue_bg.hide()
	fade_anim.play("fade_se")
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func _unhandled_input(event):
	if event is InputEventMouseMotion:
		head.rotate_y(-event.relative.x * sens)
		camera_3d.rotate_x(-event.relative.y * sens)
		camera_3d.rotation.x = clamp(camera_3d.rotation.x,deg_to_rad(-100),deg_to_rad(100))

func _physics_process(delta):
	if cross_2.visible == true and cross_1.visible == true and one_time_instruction == true:
		cross_instruction_anim.play("instruction_anim")
		one_time_instruction = false
	if fire_timer == 0:
		get_tree().change_scene_to_file("res://death_menu.tscn")
		Global.timeout = true
	if cross_2.visible == true and cross_1.visible == true and Input.is_action_pressed("click") and kill_monster == true:
		light_anim.play("light")
		monster_walk_anim.play("dying")
	if Global.jumpscare == true:
		node_2d.show()
		can_walk = false
		camera_2d.apply_shake()
		if jumpscare_audio.playing == false:
			jumpscare_audio.play()
		fade_anim.play("fade_so")
	for i in label.text:
		if text_sfx.playing == false and can_play_text_sfx == true:
			text_sfx.play()
	if darken == true:
		$"../WorldEnvironment".environment.tonemap_exposure = move_toward($"../WorldEnvironment".environment.tonemap_exposure,0.5,0.03)
		if Input.is_action_just_pressed("flash"):
			torch_btn_sfx.play()
			torch.show()
			on += 1
	if Input.is_action_pressed("flash") and on>=2:
		torch_btn_sfx.play()
		torch.hide()
		on = false
		on = 0
	if ghost_spawned == 3:
		text_anim.play("damage_text_anim")
		dialogue_bg.show()
		ghost_spawned = 4
	if can_start_fire_timer == true:
		fire_timer_node.start()
		can_start_fire_timer = false
	if timer == 0:
		timer_label.modulate = Color8(255,0,0)
		can_start_fire_timer = true
		timer = -1
	if progress_bar.value >= 50:
		kerosene_filled = true
		jerry_can_2.hide()
		picked = false
	if timer > 0:
		timer_label.text = str(timer)
		timer_label.modulate = Color8(0,255,0)
	if kerosene.emitting == false:
		progress_bar.hide()
		kerosene_sfx.stop()
	if Input.is_action_just_released("pour"):
		jerry_can_pour.play_backwards("pour")
		kerosene.emitting = false
	if picked == true:
		if Input.is_action_just_pressed("pour"):
			jerry_can_pour.play("pour")
		collision_shape_3d.disabled = true
		jerry_can_2.global_position = hand_pos.global_position
		jerry_can_2.global_rotation = hand_pos.global_rotation
		if jerry_can_2.get_parent() != null:
			jerry_can_2.get_parent().remove_child(jerry_can_2)
		get_node("Head/Camera3D").add_child(jerry_can_2)
		#picked = false
	if !ray_cast_3d.is_colliding():
		log_box_outline.hide()
		lever_outline.hide()
		room_door_outline.hide()
		ems_btn_outline.hide()
		cross_outline.hide()
		shift_btn_outline.hide()
		intruction_paper_outline.hide()
		kill_monster = false

	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("jerry_can") and Input.is_action_pressed("interact") and progress_bar.value <=0 and Global.spawn == false and shift_started == true:
		picked = true
		jerry_can_2.show()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("log_box"):
		log_box_outline.show()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("lever"):
		lever_outline.show()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("lever") and Input.is_action_pressed("interact") and kept_log == true and kerosene_filled == true:
		lever_anim.play("lever_down")
		ghost_spawned += 1
		kept_log = false
		$"../lever_back_timer".start()
		kerosene_filled = false
		log_box_par.hide()
		can_open_log_box = false
		progress_bar.value = 0
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("log_box") and Input.is_action_pressed("interact") and can_open_log_box == false:
		animation_player.play("new_animation")
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("door") and Input.is_action_pressed("interact"):
		lever_anim.play("door")
		door_sfx.play()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("door_2") and Input.is_action_pressed("interact"):
		lever_anim.play("door_2")
		door_sfx.play()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("logs") and Input.is_action_pressed("interact") and picked == false and Global.spawn == false and shift_started == true:
		hand_log_par.show()
		picked_log = true
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("log_box_in") and Input.is_action_pressed("interact") and picked_log == true:
		hand_log_par.hide()
		log_box_par.show()
		animation_player.play_backwards("new_animation")
		can_open_log_box = true
		picked_log = false
		kept_log = true
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("spirit_door") and ems_pressed == true:
		room_door_outline.show()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("spirit_door") and Input.is_action_pressed("interact") and ems_pressed == true:
			lever_anim.play("spirit_doow")
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("ems_btn") and can_press_ems == true:
		ems_btn_outline.show()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("ems_btn") and Input.is_action_pressed("interact") and can_press_ems == true:
		lever_anim.play("btn_pressed_anim")
		button_sfx.play()
		ems_pressed = true
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("burner") and Input.is_action_pressed("interact"):
		fade.play("fade_in")
		sprite_3d.hide()
		can_walk = false
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("cross_1"):
		cross_outline.show()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("cross_1") and Input.is_action_pressed("interact"): #and Global.spawn == true:
		cross_1.show()
		cross_1_placed.hide()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("cross_2"):
		cross_2_outline.show()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("cross_2") and Input.is_action_pressed("interact"):#and Global.spawn == true:
		cross_2.show()
		cross_2_placed.hide()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("monster"):
		kill_monster = true
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("instruction"):
		intruction_paper_outline.show()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("instruction") and Input.is_action_pressed("interact"):
		instructions.show()
		can_walk = false
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("start_shift"):
		shift_btn_outline.show()
	if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().is_in_group("start_shift") and Input.is_action_pressed("interact"):
		start_timer = true
		shift_started = true
		lever_anim.play("shift_btn_pressed")
		button_sfx.play()
	if instructions.visible == false and text_anim.is_playing() == false:
		can_walk = true
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir = Input.get_vector("left", "right", "front", "back")
	var direction = (head.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction and can_walk == true:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		head_bob.play("bob")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func can_pour():
	kerosene.emitting = true
func not_pour():
	kerosene.emitting = false


func _on_area_3d_area_entered(area):
	if area.is_in_group("funnel") and kerosene.emitting == true:
		progress_bar.show()
		if kerosene_sfx.playing == false:
			kerosene_sfx.playing = true
		progress_bar.value += 0.15


func _on_timer_timeout():
	if timer > 0 and Global.spawn == false and start_timer == true and ems_pressed == false:
		timer -= 1


func _on_lever_back_timer_timeout():
	lever_anim.play_backwards("lever_down")
	fire_timer_node.autostart = false
	timer = 30
	fire_timer = 10
	$"../lever_back_timer".stop()


func _on_fire_timer_timeout():
	if fire_timer > 0 and Global.spawn == false and ems_pressed == false:
		fire_timer -= 1
		timer_label.text = str(fire_timer)


func _on_text_anim_animation_finished(anim_name):
	if anim_name == "damage_text_anim":
		can_press_ems = true
	if anim_name == "monster_escape_text":
		can_walk = true
		cross_1_placed.show()
		cross_2_placed.show()
		Global.spawn = true
		fade.play("control_fade")


func _on_fade_animation_finished(anim_name):
	if anim_name == "fade_in":
		darken = true
		can_walk = false
		text_anim.play("monster_escape_text")
		monster_animation.play("scary _scene")

func play_footsteps_sfx():
	footsteps.pitch_scale = randf_range(0.8,1)
	footsteps.play()
func seen_monster():
	monster_sight.play()

func start_text_sfx():
	can_play_text_sfx = true

func stop_text_sfx():
	can_play_text_sfx = false


func _on_fade_anim_animation_finished(anim_name):
	if anim_name == "fade_so":
		get_tree().change_scene_to_file("res://death_menu.tscn")


func _on_area_3d_body_entered(body):
	kill_monster = true


func _on_area_3d_body_exited(body):
	kill_monster = false


func _on_monster_walk_anim_animation_finished(anim_name):
	if anim_name == "dying":
		light_anim.play("light_big")

func play_burning_sfx():
	burning.play()


func _on_light_anim_animation_finished(anim_name):
	if anim_name == "light_big":
		get_tree().change_scene_to_file("res://Assets/win_menu.tscn")
