extends Node2D

@onready var boxer = $BoxerItem
@onready var cursor_item: Control = $"../Cursor Item"

@onready var ui: CanvasLayer = $".."

func _process(_delta: float) -> void:
	if not is_node_ready():
		return
	
	boxer = get_child(get_child_count()-1)
	if !boxer is BoxerItem:
		boxer = null
	#if get_child(0) is BoxerItem:
		#boxer.visible = (boxer != null)
		#
		#if not boxer:
			#return

func _on_button_pressed() -> void:
	swap_with_cursor()

func swap_with_cursor() -> void:
	if !get_tree().current_scene.name == "Title":
		if cursor_item.get_child_count() > 1 and cursor_item.get_child(1) is BoxerItem and boxer != null:
			var cursor_boxer = cursor_item.get_child(1).duplicate()
			cursor_boxer.first_load = false
			var slot_boxer = boxer.duplicate()
			slot_boxer.first_load = false
			cursor_item.add_child(slot_boxer)
			boxer.queue_free()
			add_child(cursor_boxer)
			cursor_item.get_child(1).queue_free()

		elif boxer != null:
			var slot_boxer = boxer.duplicate()
			slot_boxer.first_load = false
			cursor_item.add_child(slot_boxer)
			boxer.queue_free()
		elif cursor_item.get_child_count() > 1 and cursor_item.get_child(1) is BoxerItem:
			var cursor_boxer = cursor_item.get_child(1).duplicate()
			cursor_boxer.first_load = false
			add_child(cursor_boxer)
			cursor_item.get_child(1).queue_free()
		else:
			pass

func _on_title_gender_changed() -> void:
	boxer.gender_change()
	boxer.update_appearance()

func _on_title_update_appearance() -> void:
	boxer.update_appearance()
