extends Node2D

@onready var camera = get_child(0)
@onready var cursor = get_child(3)
var viewport_size

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	viewport_size = get_viewport().get_visible_rect().size

func _process(delta):
	cursor.global_position = clamp_mouse_to_camera(camera)
	
	if Input.is_key_pressed(KEY_RIGHT):
		camera.global_position += Vector2(200, 0) * delta
	
	if Input.is_key_pressed(KEY_LEFT):
		camera.global_position -= Vector2(200, 0) * delta
	
	if Input.is_key_pressed(KEY_DOWN):
		camera.global_position += Vector2(0, 200) * delta
	
	if Input.is_key_pressed(KEY_UP):
		camera.global_position -= Vector2(0, 200) * delta

func get_camera_world_rect(camera: Camera2D) -> Rect2:
	var viewport_size = camera.get_viewport_rect().size
	var half_size = viewport_size * 0.5 * camera.zoom
	var top_left = camera.global_position - half_size
	return Rect2(top_left, half_size * 2)
	

func clamp_mouse_to_camera(camera: Camera2D) -> Vector2:
	var cam_rect = get_camera_world_rect(camera)
	var mouse_pos = get_global_mouse_position()
		
	mouse_pos.x = clamp(mouse_pos.x, cam_rect.position.x, cam_rect.position.x + cam_rect.size.x)
	mouse_pos.y = clamp(mouse_pos.y, cam_rect.position.y, cam_rect.position.y + cam_rect.size.y)
		
	return mouse_pos
