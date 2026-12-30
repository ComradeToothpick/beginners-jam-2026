extends Area2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var speed: float = 100.0

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
        "move_down"
	)

	position += direction * speed * delta

	if direction == Vector2.ZERO:
		sprite.play("idle_front")
		return

	var animation_name: String

	if direction.y < 0:
		animation_name = "walk_back"
		if direction.x < 0:
			animation_name = "walk_back_left"
		elif direction.x > 0:
			animation_name = "walk_back_right"

	elif direction.y > 0:
		animation_name = "walk_front"
		if direction.x < 0:
			animation_name = "walk_front_left"
		elif direction.x > 0:
			animation_name = "walk_front_right"

	elif direction.x < 0:
		animation_name = "walk_left"
	else:
		animation_name = "walk_right"

	sprite.play(animation_name)
