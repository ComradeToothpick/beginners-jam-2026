extends AnimatableBody2D


@export var colours = ["red", "blue", "green", "yellow", "purple", "pink", "orange"]
@export var names = ["timmy", "jimmy", ""]
@export var streets = ["baker st", "wallaby way", "example st"]
var carrying = false
var mouse_down = false
var mouse_inside = false
var offset = Vector2(0, 0)
var wrapping_colour = "red"
var wrapping_colour_correct = true
var bow_colour = "green"
var bow_colour_correct = true
var gift_name = "jimmy"
var gift_name_correct = true
var gift_address = "123 example st"
var gift_address_correct = true
var gift_length = 10 # in cm
var gift_length_accurracy = 1.0
var gift_height = 10 # in cm
var gift_height_accuracy = 1.0
@export var weight = 2.3 # in kg
var gift_weight_accuracy = 1.0
@export var image = 0
var sprite
var sticker_attached = false
var finished = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite = get_child(0)
	sprite.frame = randi() % (14 * 4)
	weight = roundf(randf() * 100) / 10
	gift_length = 10 + (roundf(randf() * 100 - 50) / 10)
	scale.x *= gift_length
	gift_height = 10 + (roundf(randf() * 100 - 50) / 10)
	scale.y *= gift_height
	wrapping_colour = colours[randi() % colours.size()]
	bow_colour = colours[randi() % colours.size()]
	gift_name = names[randi() % names.size()]
	gift_address = var_to_str(randi() % 1000) + " " + streets[randi() % streets.size()]
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if sticker_attached and !finished:
		get_child(2).visible = true
		finished = true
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
