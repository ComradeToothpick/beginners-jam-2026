extends AnimatableBody2D

var carrying = false
var mouse_down = false
var mouse_inside = false
var offset = Vector2(0, 0)
var wrapping_colour
var bow_colour
var gift_name : String
var gift_address : String
var gift_length
var gift_height
@export var weight = 2.3
@export var image = 0
var sprite

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite = get_child(0)
	sprite.frame = randi() % (14 * 4)
	weight = roundf(randf() * 100) / 10


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (mouse_down and mouse_inside):
		carrying = true
		position = get_global_mouse_position() + offset
	else:
		if carrying and mouse_down:
			position = get_global_mouse_position() + offset
		else:
			carrying = false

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
