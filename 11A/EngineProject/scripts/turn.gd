extends Node

@export var degrees_per_second: float = 90.0

@onready var marker: Node3D = get_parent() as Node3D


func _process(delta: float) -> void:
	marker.rotate_y(deg_to_rad(degrees_per_second * delta))
