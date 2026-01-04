extends Node2D

signal dice_selected
signal dice_unselected

enum DiceRoll {Snowflake=0, Gingersheild=1, Candycane=2, Present=3, Sled=4, Cocoa=5}
@export var face: DiceRoll

@export var snowflake: Texture2D
@export var snowflake_dmg:int = 1

@export var gingershield: Texture2D
@export var gingershield_dmg:int = 1

@export var cane: Texture2D
@export var cane_dmg:int = 1

@export var present: Texture2D
@export var present_dmg:int = 1

@export var sled: Texture2D
@export var sled_dmg:int = 1

@export var cocoa: Texture2D
@export var cocoa_heal:int = 1

@export var isSelectable:bool = true
@export var isSelected:bool = false

var faces = [
	{ "enum": DiceRoll.Snowflake, "texture": snowflake },
	{ "enum": DiceRoll.Gingersheild, "texture": gingershield },
	{ "enum": DiceRoll.Candycane, "texture": cane },
	{ "enum": DiceRoll.Present, "texture": present },
	{ "enum": DiceRoll.Sled, "texture": sled },
	{ "enum": DiceRoll.Cocoa, "texture": cocoa }
]

# Called when the node enters the scene tree for the first time.
func _ready():
	$SelectedBorder.hide()
	faces = [
		{ "enum": DiceRoll.Snowflake, "texture": snowflake },
		{ "enum": DiceRoll.Gingersheild, "texture": gingershield },
		{ "enum": DiceRoll.Candycane, "texture": cane },
		{ "enum": DiceRoll.Present, "texture": present },
		{ "enum": DiceRoll.Sled, "texture": sled },
		{ "enum": DiceRoll.Cocoa, "texture": cocoa }
	]
	roll()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func setSelected(isSelected):
	self.isSelected = isSelected
	if isSelected:
		$SelectedBorder.show()
		dice_selected.emit(self)
	else:
		$SelectedBorder.hide()
		dice_unselected.emit(self)

func roll():
	$Timer.start()
	


func _on_dice_clicked():
	#print("dice clicked")
	if isSelectable:
		setSelected(!isSelected)	

var rolls = 0
var shake = null
func _on_roll_timer_timeout():
	var r = randi_range(0, 5)
	#print(r)
	#print(faces[r])
	$Sprite2D.texture = faces[r].texture
	if shake == null:
		shake = Vector2(randf_range(-5,5), randf_range(-5,5))
		translate(shake)
	else:
		translate(Vector2(-shake.x, -shake.y))
		shake = null
	rolls += 1
	if rolls >= 20:
		$Timer.stop()
		rolls = 0
		self.face = faces[r].enum
		setSelected(false)
