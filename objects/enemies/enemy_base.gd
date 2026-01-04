extends Node2D


var isAttackable = false

@export var hp : int = 10

# Called when the node enters the scene tree for the first time.
func _ready():
	$Button.hide()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func setAttacability(isAttackable):
	self.isAttackable = isAttackable
	if(isAttackable):
		$Button.show()
	else:
		$Button.hide()
	
func _on_area_2d_area_entered(area):
	print("something hit")
