extends Node2D
@onready var camera_2d: Camera2D = $Camera2D
const cam_speed = 300.0
const cam_start_x = 814
const screen_size_max = Vector2(cam_start_x, 3325)
const screen_size_min = Vector2(cam_start_x, 356)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var input_direction = Vector2(0, 0)
	
	if Input.is_action_just_released("scroll down") or Input.is_action_pressed("down"):
		input_direction.y += cam_speed
	elif Input.is_action_just_released("scroll up") or Input.is_action_pressed("up"):
		input_direction.y -= cam_speed
	
	if input_direction.length() > 0:
		camera_2d.position += input_direction * get_physics_process_delta_time()
		camera_2d.position = camera_2d.position.clamp(screen_size_min, screen_size_max)
	
	





func _on_maingameback_pressed() -> void:
	get_tree().change_scene_to_file("res://main_game.tscn")
