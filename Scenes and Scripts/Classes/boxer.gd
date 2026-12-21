extends Resource
class_name Boxer

@export var name: String = "Default Name"
@export var elo: int = 1000
@export var weight: float = 150.0
@export var boxing_skill: float = 50.0
@export var gpa: float = 3.0
@export var morale: float = 50
@export var health: float = 100.0

# Appearance
var shirt: Color
var skin: Color
var pants: Color
var head: Texture2D
var nose: Texture2D
var mouth: Texture2D
var eyes: Texture2D
var hair: Color
var hairstyle: Texture2D
var body_type: Array

const SKIN_TONES = [
	Color("#FFDBAC"), # Light
	Color("#F1C27D"), # Medium Light
	Color("#E0AC69"), # Medium
	Color("#C68642"), # Tan
	Color("#8D5524"), # Brown
	Color("#5C3836")  # Dark
]

const HAIR_COLORS = [
	[Color("#FFDBAC"), # Platinum Blonde
	Color("#F1C27D"), # Blonde
	Color("#C68642"), # Hazel
	Color("#8D5524"), # Brown
	Color("#5C3836"), # Dark Brown
	Color("#212121")], # Black
	
	[Color("#FFDBAC"), # Platinum Blonde
	Color("#F1C27D"), # Blonde
	Color("#C68642"), # Hazel
	Color("#8D5524"), # Brown
	Color("#5C3836"), # Dark Brown
	Color("#212121")], # Black
	
	[Color("#8D5524"), # Brown
	Color("#5C3836"), # Dark Brown
	Color("#212121")], # Black
	
	[Color("#8D5524"), # Brown
	Color("#5C3836"), # Dark Brown
	Color("#212121")], # Black
	
	[Color("#212121")],
	
	[Color("#212121")],
]

const HAIR_STYLES = [
	[preload("uid://8oouyajy8es5"), preload("uid://iyoyg3ovixp4"), preload("uid://bba5jove6u6tb"), preload("uid://cjrxeerbyv1nb")],
	[preload("uid://dctxl3te841u2"), preload("uid://cp7nfbyb53bvt")]
]

const BODY_TYPES = [
	[preload("uid://bi64bpj3y5ivq"), preload("uid://d04bawjo7dp2e"), preload("uid://bsfisqxytopxe")],
	[preload("uid://jc85umlss65o"), preload("uid://bpo4p3loicayo"), preload("uid://bvwai0gwhkciu")]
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

const HEADS = [preload("uid://bpsrdrv1gj38e"),preload("uid://coyywln0w3k8u"), preload("uid://cg611g5lmdhkr"), preload("uid://by8524vcoi2ym")]
const EYES = [preload("uid://ba7kx06uvanc4"), preload("uid://bh2k58ob1gbnk"), preload("uid://b0gy7dqn8y4kr"), preload("uid://cva62bb27u5w8")]
const NOSES = [preload("uid://dyou87nkpabc4"), preload("uid://daggkw02vmiar"), preload("uid://ddwjmbayl32wr"), preload("uid://bsvmlj8f11q7o")]
const MOUTHS = [preload("uid://dub73bq16p1b5"), preload("uid://pid5p2ydmasq"), preload("uid://cxtc6sq4etx6s"), preload("uid://bjh2juhal45m4")]

const MALE_NAMES = [
"Josh",
"Tyler",
"Mike",
"Rob",
"Jack",
"Georgie",
"Jimbob",
"Ferris",
"Spike",
"Zephyr",
"Alan",
"Sean",
"James",
"Wilbur",
"Charlie",
"Al",
"Pete",
"Bart",
"Max",
"'Big' Bob",
"Alexander",
"Benny",
"Grayson",
"Murphy",
"Jeff"
]

const FEMALE_NAMES = [
"Kendra",
"Lori",
"Jane",
"Sarah",
"Katie",
"Jenna",
"Kim",
"Marie",
"Rebecca",
"Annie",
"Shirley",
"Sophia",
"Tamara",
"Emma",
"Veronica",
"Quinn",
"Daria",
"Tina",
"Cindy",
"Holly",
"Linda",
]

const SURNAMES = [
"Smith",
"Jones",
"Tyson",
"Ali",
"Joseph",
"Dunn",
"Johnson",
"Hawthorne",
"Edison",
"Gunner",
"Nelson",
"Montgomery",
"Munson",
"Newman",
"Diaz",
"Adams",
"Franklin",
"Carlsen",
"Fischer",
"Hobbes",
"Locke",
]

func randomize_appearance() -> void:
	skin = SKIN_TONES.pick_random()
	shirt = CLOTHING_COLORS.pick_random()
	pants = CLOTHING_COLORS.pick_random()
	eyes = EYES.pick_random()
	nose = NOSES.pick_random()
	mouth = MOUTHS.pick_random()
	head = HEADS.pick_random()
	hair = HAIR_COLORS[SKIN_TONES.find(skin)].pick_random()
	#hair = HAIR_COLORS.pick_random()
	hairstyle = HAIR_STYLES[chromosome_index()].pick_random()
	body_type = BODY_TYPES[chromosome_index()]
	
	make_random_name()

func make_random_name():
	var first_name = ([MALE_NAMES, FEMALE_NAMES][chromosome_index()]).pick_random()
	var first_name_array : Array = Globals.first_names_left[chromosome_index()]
	
	if !first_name_array.is_empty():
		first_name = first_name_array.pop_at(first_name_array.find(first_name_array.pick_random()))
	
	var last_name = SURNAMES.pick_random()
	var last_name_array : Array = Globals.last_names_left
	
	if !last_name_array.is_empty():
		last_name = last_name_array.pop_at(last_name_array.find(last_name_array.pick_random()))
	
	if !full_name_acceptable(first_name, last_name):
		make_random_name()
	else:
		name = first_name + " " + last_name
		Globals.taken_names.append(name)

func full_name_acceptable(first_name, last_name) -> bool:
	if Globals.taken_names.size() > 400:
		return true
	else:
		var full_name = first_name + " " + last_name
		if full_name in Globals.taken_names:
			return false
		else:
			return true

func chromosome_index() -> int:
	if Globals.y_chromosome:
		return 0
	else:
		return 1

func _init(
	p_name: String = "Default Name",
	p_elo: int = 1000,
	p_weight: float = 150.0,
	p_boxing_skill: float = 100.0,
	p_gpa: float = 3.0,
	p_morale: float = 100.0,
	p_health: float = 100.0
) -> void:
	name =  p_name
	elo = clampi(p_elo, 1, 3000)
	weight = clampf(p_weight, 1.0, 200.0)
	boxing_skill = clampf(p_boxing_skill, 1.0, 100.0)
	gpa = clampf(p_gpa, 1.0, 4.0)
	morale = clampf(p_morale, 1.0, 100.0)
	health = clampf(p_health, 1.0, 100.0)

func gender_change():
	hairstyle = HAIR_STYLES[chromosome_index()].pick_random()
	body_type = BODY_TYPES[chromosome_index()]
