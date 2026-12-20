extends Control

#@onready var appearance = $BoxerItem

@onready var ui: CanvasLayer = $".."
@onready var label: Label = $Label

func _process(_delta: float) -> void: #change to update function
	
	global_position = get_global_mouse_position()
	
	if get_child_count() > 1:
		if get_child(1) is BoxerItem:
			if Input.is_action_just_pressed("randomize"):
				get_child(1).randomize_appearance()
			if label != null:
				label.text = get_child(1).boxer.name
				label.show()
	else:
		if label != null:
			label.hide()
	
	if not is_node_ready():
		return

func _on_title_gender_changed() -> void:
	if get_child_count() > 1:
		if get_child(1) is BoxerItem:
			get_child(1).gender_change()

func _on_title_update_appearance() -> void:
	if get_child_count() > 1:
		if get_child(1) is BoxerItem:
			get_child(1).update_appearance()
