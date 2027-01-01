extends Node2D

@export var gift_scene: PackedScene

@export var spawn_pos = Vector2(0, 370)
@export var spawn_cooldown = 30

var accum = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	accum += delta
	if accum >= spawn_cooldown:
		accum = 0.0
		var gift = gift_scene.instantiate()
		gift.position = spawn_pos
		add_child(gift)
		
