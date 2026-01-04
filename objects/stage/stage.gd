extends Node2D

@export var dice_scn: PackedScene
@export var monster_scn: PackedScene

var selected_dice = []

var spawn_points = []

# Called when the node enters the scene tree for the first time.
func _ready():
	spawn_points = [
		[$nme_1.position],
		[$nme_2.position, $nme_3.position],
		[$nme_1.position, $nme_2.position, $nme_3.position],
		[$nme_4.position, $nme_5.position, $nme_2.position, $nme_3.position],
		[$nme_1.position, $nme_4.position, $nme_5.position, $nme_2.position, $nme_3.position]
	]
	render_dice(6)
	render_monsters(3)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func render_monsters(monster_count):
	var spawn_points = self.spawn_points[monster_count - 1]
	for p in spawn_points:
		var new_mon = monster_scn.instantiate()
		new_mon.position = p
		add_child(new_mon)

func render_dice(dice_count):
	var dice_spacing = 50
	var dice_width = 50
	var dice_y = $spawn_marker.position.y
	var total_width = (dice_count * dice_width) + (dice_count * dice_spacing)
	var cursor = 0
	var draw_pos = $spawn_marker.position.x - (total_width/2)
	
	for i in range(dice_count):
		var next_dice = dice_scn.instantiate()
		add_child(next_dice)
		next_dice.position.y = dice_y
		next_dice.position.x = draw_pos + cursor
		cursor += dice_width + dice_spacing
		next_dice.connect("dice_selected", Callable(self, "on_dice_selected"))
		next_dice.connect("dice_unselected", Callable(self, "on_dice_unselected"))

func on_dice_selected(dice):
	#print("dice selected " + str(dice))
	selected_dice.push_back(dice)
	#print("size " + str(selected_dice.size()))
	
func on_dice_unselected(dice):
	#print("dice unselected " + str(dice))
	#print(selected_dice.find(dice))
	selected_dice.remove_at(selected_dice.find(dice))
	#print("size " + str(selected_dice.size()))

func _on_roll_button_up():
	for d in selected_dice:
		d.roll()
