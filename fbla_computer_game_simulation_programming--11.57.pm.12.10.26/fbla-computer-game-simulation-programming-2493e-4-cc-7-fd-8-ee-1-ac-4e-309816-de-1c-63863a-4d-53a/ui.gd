extends CanvasLayer

const EMPTY = preload("uid://beqs6kqsky77y")

const BANANA = preload("uid://d2jh4u6uangjt")
const COCONUT = preload("uid://cqli5kdxmom55")
const COOKED_DRUMSTICK = preload("uid://cx4u02p5dt5db")

var all_items = [EMPTY, BANANA, COCONUT, COOKED_DRUMSTICK]

@onready var cursor_item: Control = $"Cursor Item"

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func get_texture(id) -> Texture2D:
	return all_items[id]
