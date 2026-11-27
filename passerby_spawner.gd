extends Node2D

@export var passerby_scene: PackedScene
var rng = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_timer_timeout() -> void:
	if passerby_scene == null:
		print("NULL in spawner: ", name, " path: ", get_path(), " scene file: ", scene_file_path)
		return
	
	var passerby = passerby_scene.instantiate()

	var visible_size := get_viewport_rect().size / 4.0
	var x := -visible_size.x / 2.0 - 50.0                                  
	var y := rng.randf_range(-visible_size.y / 2.0, visible_size.y / 2.0)
	
	passerby.position = Vector2(x, y)
	
	add_child(passerby) 
