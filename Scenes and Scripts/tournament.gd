extends Control

@onready var team_name: Label = $"UI/Team Name"
@onready var amount: Label = $"UI/Money Count/Amount"

func _ready() -> void:
	team_name.text = Globals.team_name
	amount.text = str(int(Globals.money))

func _process(_delta: float) -> void:
	pass
