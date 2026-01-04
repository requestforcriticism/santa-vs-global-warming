extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

var shake_frames = 20
var elapsed_frames = 0
var intesity = 5
var target:Node2D = null
var orig_pos = Vector2.ZERO

func calc_next_offset():
	return Vector2(randf_range(-intesity,intesity), randf_range(-intesity,intesity))

func shake(shake_frames, intensity, target:Node2D):
	self.target = target
	self.shake_frames = shake_frames
	self.intesity = intensity
	orig_pos = target.position
	print(target.to_global(target.position))
	shake_frame()
	$Timer.start()
	

func _on_timer_timeout():
	shake_frame()
	elapsed_frames += 1
	if elapsed_frames >= shake_frames:
		$Timer.stop()
		elapsed_frames = 0
		reset_pos()

func shake_frame():
	if target != null:
		var offset = calc_next_offset()
		target.translate(offset)

func reset_pos():
	if target != null:
		target.translate(orig_pos)
