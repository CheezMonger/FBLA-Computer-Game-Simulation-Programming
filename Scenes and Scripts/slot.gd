extends Node2D

@onready var appearance: Node2D = $appearance
@onready var cursor_item: Control = $"../Cursor Item"


@export var boxer: Boxer

func _ready() -> void:
	random_boxer()
func _process(_delta: float) -> void: #change to update function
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


func _on_button_pressed() -> void:
	swap_with_cursor()

func swap_with_cursor() -> void:
	var temp_boxer: Boxer = boxer
	boxer = cursor_item.boxer
	cursor_item.boxer = temp_boxer
func random_boxer():
	var new_boxer = Boxer.new()
	new_boxer.randomize_appearance()
	boxer = new_boxer
