extends Area2D
@export var cursor_item: Control
const BOXER_TOPDOWN = preload("uid://dd78bwi2mljac")
@onready var boxers: Node = $boxers

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if cursor_item.get_child_count() > 1 and cursor_item.get_child(1) is BoxerItem:
				var selected_boxer: BoxerItem = cursor_item.get_child(1)
				var new_boxer = BOXER_TOPDOWN.instantiate()
				new_boxer.position = get_global_mouse_position()
				new_boxer.boxer = selected_boxer.boxer
				new_boxer.player = true
				boxers.add_child(new_boxer)
				selected_boxer.queue_free()
