extends Node2D

class_name BoxerItem

@export var boxer: Boxer

#@onready var ui = get_parent().ui

@onready var stats: Node2D = $Stats

var first_load = true

func _ready():
	if first_load:
		first_load = false
		random_boxer()
	if get_parent().name == "Cursor Item":
		stats.show()
	else:
		stats.hide()
	update_stats()

func _process(_delta: float) -> void: #change to update function
	
	if not is_node_ready():
		return
	
	if not boxer:
		return

func update_appearance():
	
	var shirt_color : Color = Globals.jersey_color
	var pants_color : Color = Globals.accent_color
	
	for i in get_children():
		match i.name:
			"Shirt":
				i.modulate = shirt_color
				i.texture = boxer.body_type[1]
			"Pants":
				i.modulate = pants_color
				i.texture = boxer.body_type[0]
			"Skin":
				i.modulate = boxer.skin
				i.texture = boxer.body_type[2]
			"Head":
				i.self_modulate = boxer.skin
				i.texture = boxer.head
				for j in i.get_children():
					match j.name:
						"Nose":
							j.texture = boxer.nose
						"Mouth":
							j.texture = boxer.mouth
						"Eyes":
							j.texture = boxer.eyes
						"Hair":
							j.modulate = boxer.hair
							j.texture = boxer.hairstyle

func update_stats():
	for i in stats.get_children():
		if i is Label:
			match i.name:
				"HealthLabel":
					i.text = "H: " + str(boxer.health)
				"MoraleLabel":
					i.text = "M: " + str(boxer.morale)
				"EloLabel":
					i.text = "E: " + str(int(boxer.elo))
				"StrengthLabel":
					i.text = "S: " + str(boxer.boxing_skill)

func random_boxer():
	var new_boxer = Boxer.new()
	new_boxer.randomize_appearance()
	boxer = new_boxer
	update_appearance()

func randomize_appearance():
	boxer.randomize_appearance()
	update_appearance()

func gender_change():
	boxer.gender_change()
	update_appearance()
