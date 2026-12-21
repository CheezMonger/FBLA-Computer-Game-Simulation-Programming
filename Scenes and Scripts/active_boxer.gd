extends CharacterBody2D

var boxer:Boxer
@onready var appearance: Node2D = $appearance
@onready var center: Node2D = $appearance/head/center

@export var player:bool
@onready var animation_player: AnimationPlayer = $AnimationPlayer
var is_attacking = false
func _ready() -> void:
	if !boxer:
		boxer = Boxer.new()
		boxer.randomize_appearance()
	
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

func _physics_process(delta: float) -> void:
	if velocity != Vector2.ZERO:
		if !is_attacking:
			animation_player.play("walk",0.05)
	for i in get_parent().get_children():
		if i.player != player:
			look_at(i.position)
			var direction = (i.global_position - global_position).normalized()
			if position.distance_to(i.position) > 70:
				velocity += direction * 6
			if position.distance_to(i.position) < 40:
				if !is_attacking:
					is_attacking = true
					animation_player.play("punch_r",0.3)

			


	move_and_slide()


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "punch_r":
		is_attacking =false


func _on_glove_hit_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and is_attacking:
		body.velocity += (body.global_position - global_position).normalized()*-100
