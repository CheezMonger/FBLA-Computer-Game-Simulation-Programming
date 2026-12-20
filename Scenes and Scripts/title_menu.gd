extends Control

@onready var m_button: CheckBox = $CanvasLayer/Male/Button
@onready var f_button: CheckBox = $CanvasLayer/Female/Button

signal gender_changed

signal update_appearance

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	#print(get_tree().current_scene.name)
	if get_tree().current_scene.name == "Title":
		m_button.button_pressed = Globals.y_chromosome
		f_button.button_pressed = !Globals.y_chromosome

func _on_male_button_pressed() -> void:
	Globals.y_chromosome = true
	emit_signal("gender_changed")

func _on_female_button_pressed() -> void:
	Globals.y_chromosome = false
	emit_signal("gender_changed")

func _on_jersey_color_color_changed(color: Color) -> void:
	Globals.jersey_color = color
	emit_signal("update_appearance")
	
func _on_accent_color_color_changed(color: Color) -> void:
	Globals.accent_color = color
	emit_signal("update_appearance")

func _on_line_edit_text_changed(new_text: String) -> void:
	Globals.team_name = new_text

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes and Scripts/tournament.tscn")
