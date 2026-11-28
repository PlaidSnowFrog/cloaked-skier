class_name Spawner
extends Node2D

@export var scene: PackedScene
@export var min_y := -59.0
@export var max_y := 59.0
@export var interval := 1.0:
	set(v):
		interval = v
		if is_node_ready():
			$Timer.wait_time = v

var rng := RandomNumberGenerator.new()

func _ready() -> void:
	$Timer.wait_time = interval
	$Timer.timeout.connect(_spawn)

func _spawn() -> void:
	if scene == null:
		push_warning("%s has no scene set" % get_path())
		return
	# Spawn at the spawner's own x (where you placed it in the editor),
	# at a random height between min_y and max_y in world coordinates.
	var y := rng.randf_range(min_y, max_y)
	var obj := scene.instantiate() as Node2D
	add_child(obj)
	obj.global_position = Vector2(global_position.x, y)
