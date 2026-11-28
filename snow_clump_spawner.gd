extends Node2D

@export var clump_scene: PackedScene
var rng := RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not $Timer.timeout.is_connected(_on_timer_timeout):
		$Timer.timeout.connect(_on_timer_timeout)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_timer_timeout() -> void:
	var clump = clump_scene.instantiate()
	
	var visible_size := get_viewport_rect().size / 4.0
	var x = visible_size.x / 2.0 + 50.0
	var y = rng.randf_range((-visible_size.y / 2.0 + 50), (visible_size.y / 2.0-50))	
	clump.global_position.x = x
	clump.global_position.y = y
	
	add_child(clump)
