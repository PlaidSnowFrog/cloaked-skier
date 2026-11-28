extends Node

func _ready() -> void:
	# Keep running while the tree is paused, otherwise we could never unpause
	process_mode = Node.PROCESS_MODE_ALWAYS

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("game_pause"):
		get_tree().paused = !get_tree().paused
	if Input.is_action_just_pressed("game_quit"):
		get_tree().paused = false   # otherwise the next scene starts frozen
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
