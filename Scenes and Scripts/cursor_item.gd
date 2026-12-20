extends Control

@onready var appearance: Node2D = $appearance

@export var boxer: Boxer

const ACTIVE_BOXER = preload("res://Scenes and Scripts/active_boxer.tscn")
func _process(_delta: float) -> void: #change to update function


	global_position = get_global_mouse_position()
	if not is_node_ready():
		return
	
	appearance.visible = (boxer != null)
	if not boxer:
		return
	
	for i in appearance.get_children():
		match i.name:
			"head":
				i.modulate = boxer.hair
			"arm_r1", "arm_l1":
				i.modulate = boxer.skin 
			"glove_r", "glove_l":
				i.modulate = boxer.gloves
			"shoe_r", "shoe_l":
				i.modulate = boxer.shoes


func _on_chessboxing_ring_was_clicked(ring) -> void:
	if boxer:
		
		var active_boxer = ACTIVE_BOXER.instantiate()
		active_boxer.boxer = boxer
		active_boxer.position = get_global_mouse_position()
		active_boxer.player  =true
		ring.boxers.add_child(active_boxer)
		boxer = null
