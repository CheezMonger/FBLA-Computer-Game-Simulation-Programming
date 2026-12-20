extends Node2D

@onready var posts = [$posts/post1, $posts/post2, $posts/post3, $posts/post4]
@onready var lines = [$lines/line1, $lines/line2, $lines/line3, $lines/line4]
@onready var boxers: Node = $boxers

signal was_clicked(ring)
func _ready() -> void:
	update_lines()
func _physics_process(_delta: float) -> void:
	update_lines()

func update_lines() -> void:
	#This was very hard to do
	var ring_center: Vector2 = Vector2.ZERO
	for post in posts:
		ring_center += post.global_position
	ring_center /= 4.0

	for i in range(4):
		var line: Line2D = lines[i]
		var point1_global: Vector2 = posts[i].global_position
		var point3_global: Vector2 = posts[(i + 1) % 4].global_position
		var midpoint_global: Vector2 = point1_global.lerp(point3_global, 0.5)
		
		var outward_dir: Vector2 = (midpoint_global - ring_center).normalized()
		var point2_global: Vector2 = midpoint_global
		var max_stretch: float = 0.0

		for boxer in boxers.get_children():
			if not is_instance_valid(boxer) or not is_instance_valid(boxer.center):
				continue
			
			var boxer_pos: Vector2 = boxer.center.global_position
			var line_vec: Vector2 = point3_global - point1_global
			var progress: float = (boxer_pos - point1_global).dot(line_vec) / line_vec.length_squared()
			
			if progress >= 0.0 and progress <= 1.0:
				var dist_outside: float = (boxer_pos - midpoint_global).dot(outward_dir)
				if dist_outside > max_stretch:
					max_stretch = dist_outside
					point2_global = boxer_pos

		line.points = PackedVector2Array([
			line.to_local(point1_global),
			line.to_local(point2_global),
			line.to_local(point3_global)
		])
func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		was_clicked.emit(self)
