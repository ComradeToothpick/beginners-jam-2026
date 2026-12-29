extends AnimatableBody2D

var flipped = false
var start_pos = Vector2(0, 0)
var carrying = false
var mouse_down = false
var mouse_inside = false
var offset = Vector2(0, 0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_pos = position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (mouse_down and mouse_inside):
		carrying = true
		if flipped:
			position.x = maxf(get_global_mouse_position().x + offset.x, start_pos.x)
		else:
			position.x = minf(get_global_mouse_position().x + offset.x, start_pos.x)
	else:
		if carrying and mouse_down:
			if flipped:
				position.x = maxf(get_global_mouse_position().x + offset.x, start_pos.x)
			else:
				position.x = minf(get_global_mouse_position().x + offset.x, start_pos.x)
		else:
			carrying = false

func _mouse_enter() -> void:
	mouse_inside = true

func _mouse_exit() -> void:
	mouse_inside = false

func _unhandled_input(event):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT and mouse_inside:
			get_viewport().set_input_as_handled()
			offset.x = position.x - get_global_mouse_position().x
			mouse_down = true
		if !event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			position = start_pos
			offset = Vector2(0, 0)
			mouse_down = false
