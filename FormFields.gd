extends BoxContainer

var text_list : Array
var gift_length
var gift_height
var weight
@export var label_scene: PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_submit_button_pressed() -> void:
	var i = 0
	while i < 7:
		if i < 4:
			text_list.append(get_child(i).text)
		else:
			if i == 4:
				gift_length = str_to_var(get_child(i).text)
			elif i == 5:
				gift_height = str_to_var(get_child(i).text)
			elif i == 6:
				weight = str_to_var(get_child(i).text)
		get_child(i).clear()
		i += 1
	# Spawn a label and set the values
	var label = label_scene.instantiate()
	label.wrapping_colour = text_list[0]
	label.bow_colour = text_list[1]
	label.gift_name = text_list[2]
	label.gift_address = text_list[3]
	label.gift_length = gift_length
	label.gift_height = gift_height
	label.weight = weight
	label.position = get_global_mouse_position()
	get_viewport().add_child(label)
