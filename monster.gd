extends CharacterBody3D

var player = null
var speed = 2
var target_pos = null
@export var player_path : NodePath
@onready var navigation_agent_3d = $NavigationAgent3D
@onready var monster_patrol_point_1 = $"../monster_patrol_point_1"
@onready var monster_patrol_point_2 = $"../monster_patrol_point_2"
@onready var monster_patrol_point_3 = $"../monster_patrol_point_3"
@onready var monster_patrol_point_4 = $"../monster_patrol_point_4"
@onready var monster_patrol_point_5 = $"../monster_patrol_point_5"
@onready var monster_patrol_point_6 = $"../monster_patrol_point_6"
@onready var monster_patrol_point_7 = $"../monster_patrol_point_7"
@onready var monster_walk_anim = $Sketchfab_Scene/monster_walk_anim


var patrol_points_list = null
var can_chase_player: bool = false
func _ready():
	target_pos = monster_patrol_point_1.global_position
	player = get_node(player_path)
	patrol_points_list = [monster_patrol_point_1.global_position,monster_patrol_point_2.global_position,monster_patrol_point_3.global_position,monster_patrol_point_4.global_position,monster_patrol_point_5.global_position,monster_patrol_point_6.global_position,monster_patrol_point_7.global_position]
func _physics_process(delta):
	if global_position.distance_to(player.global_position) < 0.5 and Global.spawn == true:
		Global.jumpscare = true
	if global_position.distance_to(player.global_position) < 3 and Global.spawn == true:
		speed = 6
		monster_walk_anim.speed_scale = 3
		target_pos = player.global_transform.origin
		velocity = Vector3.ZERO
		navigation_agent_3d.set_target_position(target_pos)
		var next_nav_point = navigation_agent_3d.get_next_path_position()
		velocity = (next_nav_point-global_transform.origin).normalized() * speed
		look_at(Vector3(player.global_position.x,global_position.y,player.global_position.z))
		move_and_slide()
	if global_position.distance_to(player.global_position) > 3 and Global.spawn == true:
		speed = 2
		velocity = Vector3.ZERO
		navigation_agent_3d.set_target_position(target_pos)
		var next_nav_point = navigation_agent_3d.get_next_path_position()
		velocity = (next_nav_point-global_transform.origin).normalized() * speed
		look_at(Vector3(target_pos.x,global_position.y,target_pos.z))
		move_and_slide()
	


func _on_timer_2_timeout():
	var rno = randi_range(0,7)
	for i in range(rno):
		target_pos = patrol_points_list[i] 

func _on_area_3d_body_entered(body):
	if body.is_in_group("player"):
		can_chase_player = true


func _on_area_3d_body_exited(body):
	if body.is_in_group("player"):
		can_chase_player = false
