extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DialogueManager.show_dialogue_balloon_scene("res://Dialogue/balloon_opening.tscn", load("res://Dialogue/opening.dialogue"), "start")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_new_game_button_pressed() -> void:
	get_tree().change_scene_to_file("res://GameScene.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
