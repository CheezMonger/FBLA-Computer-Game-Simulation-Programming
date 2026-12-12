extends Node2D

@onready var item: Sprite2D = $Item

@export var id = 0

@onready var ui: CanvasLayer = get_parent()

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	item.texture = ui.get_texture(id)

func _on_button_pressed() -> void:
	swap_with_cursor()

func swap_with_cursor():
	var temp = id
	id = ui.cursor_item.id
	ui.cursor_item.id = temp
