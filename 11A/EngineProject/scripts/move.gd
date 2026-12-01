extends Node

@export var speed: float = 1.0
@export var stop_at_boundary: bool = false
@export var boundary_x: float = 3.0

@onready var marker: Node3D = get_parent() as Node3D


func _process(delta: float) -> void:
	var next_position := marker.global_position
	next_position.x += speed * delta
	if stop_at_boundary and speed > 0.0:
		next_position.x = minf(next_position.x, boundary_x)
	marker.global_position = next_position
