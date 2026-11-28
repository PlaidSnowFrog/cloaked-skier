class_name Spawner
extends Node2D

enum SpawnSide { LEFT, RIGHT }

@export var scene: PackedScene
@export var side: SpawnSide = SpawnSide.RIGHT
@export var offscreen_margin := 50.0
@export var vertical_padding := 50.0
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
	var half := get_viewport_rect().size / 8.0  # (size / 4) / 2, as before
	var x := half.x + offscreen_margin
	if side == SpawnSide.LEFT:
		x = -x
	var y := rng.randf_range(-half.y + vertical_padding, half.y - vertical_padding)
	var obj := scene.instantiate()
	obj.position = Vector2(x, y)
	add_child(obj)
