extends CharacterBody2D
class_name TopDownBoxer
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
@export var player: bool
@onready var hair: Sprite2D = $visuals/hair
@onready var eyes: Sprite2D = $visuals/eyes
@onready var arm_l: Node2D = $visuals/arm_l
@onready var upper_arm_l: Sprite2D = $visuals/arm_l/UpperArmL
@onready var lower_arm_l: Sprite2D = $visuals/arm_l/UpperArmL/LowerArmL
@onready var glovel: Sprite2D = $visuals/arm_l/UpperArmL/LowerArmL/Glove
@onready var wristbandl: Sprite2D = $visuals/arm_l/UpperArmL/LowerArmL/Wristband
@onready var strapl: Sprite2D = $visuals/arm_l/UpperArmL/Strap
@onready var arm_r: Node2D = $visuals/arm_r
@onready var upper_arm_r: Sprite2D = $visuals/arm_r/UpperArmR
@onready var lower_arm_r: Sprite2D = $visuals/arm_r/UpperArmR/LowerArmR
@onready var glover: Sprite2D = $visuals/arm_r/UpperArmR/LowerArmR/Glove
@onready var wristbandr: Sprite2D = $visuals/arm_r/UpperArmR/LowerArmR/Wristband
@onready var strapr: Sprite2D = $visuals/arm_r/UpperArmR/Strap
@export var move_speed: float = 100.0
var target: TopDownBoxer = null


func _ready() -> void:
	if !boxer:
		boxer = Boxer.new()
		boxer.randomize_appearance()

func update_visuals():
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


func _physics_process(_delta: float) -> void:
	update_visuals()
	find_target()
	
	if target:
		var dir = global_position.direction_to(target.global_position)
		var dist = global_position.distance_to(target.global_position)
		
		#2,5secs
		var cycle = fmod((Time.get_ticks_msec() / 1000.0) + (get_instance_id() * 0.37), 2.5)
		
		if cycle < 1.8:
			# 1circle
			var side = 1.0 if int(Time.get_ticks_msec() / 2500.0) % 2 == 0 else -1.0
			var orbit = dir.orthogonal() * side
			var pull = clamp((dist - 140.0) / 50.0, -1.0, 1.0)
			velocity = (orbit + dir * pull).normalized() * move_speed 
		elif cycle < 2.1:
			#2.attack
			velocity = dir * (move_speed * 2.8)
		else:
			#3.dogdge
			velocity = (-dir + dir.orthogonal() * 0.5).normalized() * (move_speed * 2.2)
			
		look_at(target.global_position)
		move_and_slide()

func find_target() -> void:
	target = null
	
	for child in get_parent().get_children():
		if child is TopDownBoxer and child != self:
			target = child
