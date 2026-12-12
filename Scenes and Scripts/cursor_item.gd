extends Control

@onready var appearance: Node2D = $appearance

@export var boxer: Boxer


func _process(_delta: float) -> void: #change to update function

	global_position = get_global_mouse_position()
	if not is_node_ready():
		return
	
	appearance.visible = (boxer != null)
	if not boxer:
		return
	
	for i in appearance.get_children():
		match i.name:
			"Shirt":
				i.modulate = boxer.shirt
			"Pants":
				i.modulate = boxer.pants
			"Skin":
				i.modulate = boxer.skin
