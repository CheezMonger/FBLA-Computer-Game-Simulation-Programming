extends Area2D

@export var rope_push_force: float = 1500.0

func _process(delta: float) -> void:
	for body in get_overlapping_bodies():
		if body is CharacterBody2D:
			var to_center: Vector2 = (global_position - body.global_position).normalized()

			body.velocity += to_center * rope_push_force * delta
