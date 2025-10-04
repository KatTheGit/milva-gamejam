extends Node2D

# arbitrary
var bpm: float;             # Frequency
var bobbing = 0.8
var down_ratio = 0.2;
var base_scale = 1.0
var identifier: int;

@onready var main = $"../.."

# if was clicked
func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("click"):
		print("haiii :3 my name is ", identifier)
		main.was_selected(identifier)

var period_counter: float = 0.0;
var shitfuck: bool = false;
var shitfuck2: bool = false;
func _physics_process(delta: float) -> void:
	var period: float = 1.0 / (bpm/60.0) # Period
	var size = 15.0/(bobbing*2.0)

	period_counter += delta
	# reset
	if period_counter > period:
		period_counter = 0
		shitfuck = false
		shitfuck2 = false
	# Animate to the beat
	if period_counter < period*down_ratio and shitfuck == false:
		self.scale = Vector2(base_scale*bobbing, base_scale*bobbing)
		self.position += Vector2(size, size)
		shitfuck = true
	if period_counter > period*down_ratio and shitfuck2 == false:
		self.scale = Vector2(base_scale, base_scale)
		self.position -= Vector2(size, size)
		shitfuck2 = true
