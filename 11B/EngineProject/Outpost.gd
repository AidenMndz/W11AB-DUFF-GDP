extends Node2D

@export var show_range_hint: bool = true
@export var interaction_range: float = 86.0

@onready var courier: CharacterBody2D = $Courier
@onready var status: Label = $Status
@onready var gate_collision: CollisionShape2D = $Gate/CollisionShape2D

const TERMINAL := Vector2(486, 260)
var gate_open: bool = false
var activation_count: int = 0

func _process(_delta: float) -> void:
	queue_redraw()

func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.physical_keycode:
			KEY_E:
				interact()
			KEY_R:
				get_tree().reload_current_scene()
			KEY_H:
				show_range_hint = not show_range_hint

func is_in_range() -> bool:
	return courier.position.distance_to(TERMINAL) <= interaction_range

func interact() -> void:
	if gate_open:
		status.text = "Relay online. Gate is already open."
	elif not is_in_range():
		status.text = "Out of range. Move closer to the relay."
	else:
		gate_open = true
		activation_count += 1
		gate_collision.set_deferred("disabled", true)
		status.text = "Relay online. Gate open. Head to the exit."

func _draw() -> void:
	draw_rect(Rect2(0, 0, 800, 480), Color("#111923"))
	draw_rect(Rect2(24, 111, 752, 310), Color("#192733"))
	for x in range(40, 777, 32):
		draw_line(Vector2(x, 111), Vector2(x, 421), Color("#263845"))
	for y in range(133, 422, 32):
		draw_line(Vector2(24, y), Vector2(776, y), Color("#263845"))

	if show_range_hint:
		var ring := Color("#65f2d2") if is_in_range() else Color("#597485")
		draw_arc(TERMINAL, interaction_range, 0, TAU, 64, ring, 2, true)
	draw_rect(Rect2(TERMINAL - Vector2(20, 20), Vector2(40, 40)), Color("#254453"))
	draw_circle(TERMINAL, 8, Color("#65f2d2") if gate_open else Color("#ffc87c"))
	draw_rect(Rect2(625, 111, 20, 310), Color("#4c6878"))
	draw_rect(Rect2(625, 214, 20, 92), Color("#192733") if gate_open else Color("#f09a72"))
	draw_rect(Rect2(675, 230, 79, 57), Color("#347963") if gate_open else Color("#344653"))
	draw_string(ThemeDB.fallback_font, Vector2(696, 265), "EXIT", HORIZONTAL_ALIGNMENT_LEFT, -1, 17)
	draw_circle(courier.position, 13, Color("#b6edff"))
	draw_circle(courier.position, 5, Color("#327da3"))
