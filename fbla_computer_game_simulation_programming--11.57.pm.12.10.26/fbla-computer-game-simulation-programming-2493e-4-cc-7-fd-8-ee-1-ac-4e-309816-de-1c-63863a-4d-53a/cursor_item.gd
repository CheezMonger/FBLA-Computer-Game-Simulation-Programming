extends Control

@onready var item: Sprite2D = $Item

@export var id = 0

@onready var ui: CanvasLayer = get_parent()

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	item.texture = ui.get_texture(id)
	position = get_global_mouse_position()
