extends Resource
class_name Boxer

@export var name: String = "Default Name"
@export var elo: int = 1000
@export var weight: float = 150.0
@export var boxing_skill: float = 10.0
@export var gpa: float = 3.0
@export var morale: float = 0.5
@export var health: float = 100.0

# Appearance
var gloves: Color
var skin: Color
var shoes: Color
var hair: Color

const SKIN_TONES = [
	Color("#FFDBAC"), # Light
	Color("#F1C27D"), # Medium Light
	Color("#E0AC69"), # Medium
	Color("#C68642"), # Tan
	Color("#8D5524"), # Brown
	Color("#5C3836")  # Dark
]

const CLOTHING_COLORS = [
	Color.CRIMSON,
	Color.ROYAL_BLUE,
	Color.FOREST_GREEN,
	Color.GOLD,
	Color.REBECCA_PURPLE,
	Color.DARK_SLATE_GRAY,
	Color.WHITE_SMOKE
]
const HAIR_COLORS = [
	Color.DIM_GRAY,
	Color.SADDLE_BROWN,
	Color.SIENNA,
	Color.PERU,
	Color.SANDY_BROWN,
	Color.GOLDENROD,
	Color.WHEAT,
	Color.FIREBRICK,
	Color.SILVER,
	Color.DIM_GRAY
]



func randomize_appearance() -> void:
	skin = SKIN_TONES.pick_random()
	hair = HAIR_COLORS.pick_random()
	gloves = CLOTHING_COLORS.pick_random()
	shoes = CLOTHING_COLORS.pick_random()
	


func _init(
	p_name: String = "Default Name",
	p_elo: int = 1000,
	p_weight: float = 150.0,
	p_boxing_skill: float = 10.0,
	p_gpa: float = 3.0,
	p_morale: float = 0.5,
	p_health: float = 100.0
) -> void:
	name =  p_name
	elo = clampi(p_elo, 1, 3000)
	weight = clampf(p_weight, 1.0, 200.0)
	boxing_skill = clampf(p_boxing_skill, 1.0, 100.0)
	gpa = clampf(p_gpa, 1.0, 4.0)
	morale = clampf(p_morale, 0.0, 1.0)
	health = clampf(p_health, 1.0, 100.0)
