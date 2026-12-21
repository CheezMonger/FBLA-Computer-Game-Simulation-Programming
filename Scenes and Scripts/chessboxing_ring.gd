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
	#hard to do. Calutates the lines oly visual though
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
		var line_vec: Vector2 = point3_global - point1_global
		var line_len_sq: float = line_vec.length_squared()

		var contact_points: Array[Dictionary] = []

		for boxer in boxers.get_children():
			if not is_instance_valid(boxer) or not is_instance_valid(boxer.center):
				continue
			
			var boxer_pos: Vector2 = boxer.center.global_position
			var progress: float = (boxer_pos - point1_global).dot(line_vec) / line_len_sq
			
			if progress > 0.0 and progress < 1.0:
				var dist_outside: float = (boxer_pos - midpoint_global).dot(outward_dir)
				if dist_outside > 0.0:
					contact_points.append({
						"progress": progress,
						"pos": boxer_pos
					})

	
		contact_points.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
			return a["progress"] < b["progress"]
		)


		var new_points: PackedVector2Array = PackedVector2Array([line.to_local(point1_global)])
		
		for cp in contact_points:
			new_points.append(line.to_local(cp["pos"]))
			
		new_points.append(line.to_local(point3_global))
		
		line.points = new_points

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		was_clicked.emit(self)
func _on_outofbounds_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		var to_center: Vector2 = global_position - body.global_position
		var direction: Vector2 = to_center.normalized()
		var distance: float = to_center.length()
		
		# Raise these numbers—50 to 100 px/s is slower than normal walking speed
		var bounce_speed: float = clampf(distance * 5.0, 400.0, 800.0)
		
		# Use '=' to override their outward momentum, or '+=' to add an inward impulse
		body.velocity = direction * bounce_speed
