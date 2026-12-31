extends Area2D

@export var weight = 1.0

var carrying = false
var mouse_down = false
var mouse_inside = false
var offset = Vector2(0, 0)
var measurment = 0.0
var occupied = false
var cur_object = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !occupied and mouse_down and (mouse_inside or carrying):
		carrying = true
		position = get_global_mouse_position() + offset
	else:
		carrying = false
	if occupied and cur_object.carrying:
		occupied = false
		measurment = 0.0
	if occupied and cur_object != null and !carrying:
		cur_object.global_position = global_position
	if !occupied and !carrying:
		var bodies = get_overlapping_bodies()
		for body in bodies:
			if occupied:
				break
			if body == null:
				continue
			if body.weight == 0 or body.carrying:
				continue
			cur_object = body
			cur_object.global_position = global_position
			occupied = true
	if occupied and !carrying:
		measurment = cur_object.weight


func _mouse_enter() -> void:
	mouse_inside = true

func _mouse_exit() -> void:
	mouse_inside = false

func _unhandled_input(event):
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_ESCAPE:
			get_tree().quit()
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT and mouse_inside:
			get_viewport().set_input_as_handled()
			offset = position - get_global_mouse_position()
			mouse_down = true
		if !event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			offset = Vector2(0, 0)
			mouse_down = false
