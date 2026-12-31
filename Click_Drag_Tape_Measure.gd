extends AnimatableBody2D

var flipped = false
var carrying = false
var mouse_down = false
var mouse_inside = false
var offset = Vector2(0, 0)
var measurment = float(0)
@export var weight = 1.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (mouse_down and mouse_inside):
		carrying = true
	if carrying and mouse_down:
		position = get_global_mouse_position() + offset
	else:
		carrying = false

func _mouse_shape_enter(idx) -> void:
	if idx == 0:
		mouse_inside = true
	else:
		mouse_inside = false

func _mouse_shape_exit(idx) -> void:
	if idx == 0:
		mouse_inside = false

func _unhandled_input(event):
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_F and carrying:
			get_viewport().set_input_as_handled()
			if flipped:
				flipped = false
			else:
				flipped = true
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT and mouse_inside:
			get_viewport().set_input_as_handled()
			offset = position - get_global_mouse_position()
			mouse_down = true
		if !event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			offset = Vector2(0, 0)
			mouse_down = false
