extends Node

@export var tint: Color = Color.CYAN


func _ready() -> void:
	var mesh := get_parent().get_node("Mesh") as MeshInstance3D
	var material := StandardMaterial3D.new()
	material.albedo_color = tint
	mesh.material_override = material
