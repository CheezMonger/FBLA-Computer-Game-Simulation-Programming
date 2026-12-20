extends Node

static var money : int = 0
static var jersey_color : Color = Color(0.136, 0.16, 0.526)
static var accent_color : Color = Color(0.992, 0.792, 0.0)
static var y_chromosome : bool = true
static var team_name : String = "The Chessboxing Champions"

static var first_names_left = [Boxer.MALE_NAMES.duplicate(true), Boxer.FEMALE_NAMES.duplicate(true)]
static var last_names_left = Boxer.SURNAMES.duplicate(true)
static var taken_names = []

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass
