extends Area2D

var wrapping_colour
var bow_colour
var gift_name
var gift_address
var gift_length
var gift_height
var weight
var mouse_inside = false
var carrying = false
var mouse_down = false
var offset

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _mouse_enter() -> void:
	mouse_inside = true

func _mouse_exit() -> void:
	mouse_inside = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var overlapping_gift = get_overlapping_bodies()
	if carrying and !mouse_down:
		for gift in overlapping_gift:
			if !gift.sticker_attached:
				gift.sticker_attached = true
				if wrapping_colour.naturalnocasecmp_to(gift.wrapping_colour) != 0:
					gift.wrapping_colour_correct = false
				if bow_colour.naturalnocasecmp_to(gift.bow_colour) != 0:
					gift.bow_colour_correct = false
				if gift_name.naturalnocasecmp_to(gift.gift_name) != 0:
					gift.gift_name_correct = false
				if gift_address.naturalnocasecmp_to(gift.gift_address) != 0:
					gift.gift_address_correct = false
				gift.gift_length_accuracy = abs(gift_length / gift.gift_length)
				gift.gift_height_accuracy = abs(gift_height / gift.gift_height)
				gift.gift_weight_accuracy = abs(weight / gift.weight)
				queue_free()
				break
	if (mouse_down and mouse_inside):
		carrying = true
		position = get_global_mouse_position() + offset
	else:
		if carrying and mouse_down:
			position = get_global_mouse_position() + offset
		else:
			carrying = false

func _unhandled_input(event):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT and mouse_inside:
			get_viewport().set_input_as_handled()
			offset = position - get_global_mouse_position()
			mouse_down = true
		if !event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			offset = Vector2(0, 0)
			mouse_down = false
