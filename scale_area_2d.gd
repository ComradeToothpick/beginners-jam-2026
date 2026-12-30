extends Area2D

var occupied = false
var cur_object

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if occupied and cur_object.carrying:
		occupied = false
		get_parent().measurment = float(0)
	if occupied:
		cur_object.global_position = global_position
		get_parent().measurment = cur_object.weight
	if !occupied:
		var bodies = get_overlapping_bodies()
		for body in bodies:
			if occupied:
				break
			cur_object = body
			while cur_object.get_parent() != null and cur_object.get_parent() is not Node2D:
				cur_object = cur_object.get_parent()
			cur_object.global_position = global_position
			occupied = true
