extends AnimatableBody2D

var mouse_down = false
var offset = Vector2(0, 0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (mouse_down and mouse_shape_entered):
		position = get_global_mouse_position() + offset

func _unhandled_input(event):
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_ESCAPE:
			get_tree().quit()
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			offset = position - get_global_mouse_position()
			mouse_down = true
		if !event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			offset = Vector2(0, 0)
			mouse_down = false
