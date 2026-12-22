extends CharacterBody2D
@onready var head: Sprite2D = $visuals/head
const HAIR_1 = preload("uid://8oouyajy8es5")
const HAIR_2 = preload("uid://iyoyg3ovixp4")
const HAIR_3 = preload("uid://bba5jove6u6tb")
const HAIR_4 = preload("uid://cjrxeerbyv1nb")
const HAIR_5 = preload("uid://dctxl3te841u2")
const HAIR_6 = preload("uid://cp7nfbyb53bvt")
const TD_HAIR_1 = preload("uid://bogr27r1yu7m1")
const TD_HAIR_2 = preload("uid://cjxurva3jf3a5")
const TD_HAIR_3 = preload("uid://dcwwfut5w57vy")
const TD_HAIR_4 = preload("uid://bv3l44lf5f0li")
const TD_HAIR_5 = preload("uid://bv8ghmhwbg178")
const TD_HAIR_6 = preload("uid://x8u02a0djp2v")

var boxer:Boxer
@onready var hair: Sprite2D = $visuals/hair
@onready var upper_arm_r: Sprite2D = $visuals/arm_r/UpperArmR
@onready var lower_arm_r: Sprite2D = $visuals/arm_r/UpperArmR/LowerArmR
@onready var upper_arm_l: Sprite2D = $visuals/arm_l/UpperArmL
@onready var lower_arm_l: Sprite2D = $visuals/arm_l/UpperArmL/LowerArml
@onready var strapr: Sprite2D = $visuals/arm_r/UpperArmR/Strap
@onready var strapl: Sprite2D = $visuals/arm_l/UpperArmL/Strap
@onready var glover: Sprite2D = $visuals/arm_r/UpperArmR/Glove
@onready var glovel: Sprite2D = $visuals/arm_l/UpperArmL/Glove
@onready var wristbandr: Sprite2D = $visuals/arm_r/UpperArmR/Wristband
@onready var wristbandl: Sprite2D = $visuals/arm_l/UpperArmL/Wristband

func _physics_process(_delta: float) -> void:
	head.self_modulate = boxer.skin
	hair.self_modulate = boxer.hair
	upper_arm_r.self_modulate = boxer.skin
	upper_arm_l.self_modulate = boxer.skin
	
	lower_arm_l.self_modulate = boxer.skin
	lower_arm_r.self_modulate = boxer.skin
	strapl.self_modulate = Globals.jersey_color
	strapr.self_modulate = Globals.jersey_color
	glover.self_modulate =  Globals.jersey_color
	glovel.self_modulate =  Globals.jersey_color
	
	wristbandl.self_modulate = Globals.accent_color
	wristbandr.self_modulate = Globals.accent_color
	match boxer.hairstyle:
		HAIR_1:
			hair.texture = TD_HAIR_1

		HAIR_2:
			hair.texture = TD_HAIR_2
		HAIR_3:
			hair.texture = TD_HAIR_3
		HAIR_4:
			hair.texture = TD_HAIR_4
		HAIR_5:
			hair.texture = TD_HAIR_5
		HAIR_6:
			hair.texture = TD_HAIR_6
