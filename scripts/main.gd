extends Node2D

# option "template"
var option = preload("res://scenes/option.tscn")
var level1 = preload("res://scenes/level1.tscn")
var level2 = preload("res://scenes/level2.tscn")

@export var option_container: Node2D
## How much the option is shrunk during the animation.
## 1.0 = not shrunk at all, 0.1 = super small
@export var bobbing: float = 0.99
@export var option_x_spacing: float = 250.0
@export var option_y_spacing: float = 120.0
@onready var audio_player = $AudioStreamPlayer2D

var level = 0
var true_level = 0
var stage = 0

var correct_guesses = 0
var wrong_guesses = 0

# super ugly zone
var lv1_correct: float = 130.0
var lv1_wrong = [200.0, 60.0, 40.0, 150.0]
var lv1_song = preload("res://assets/music/lv1_Kargus clip.wav")
var lv1_song_long = preload("res://assets/music/lv1_Kargus long clip.wav")
var lv1_texture_correct = preload("res://assets/correct/Level_1_-_Kargus.png")
var lv1_textures_wrong = [preload("res://assets/wrong/Wrong_1.png"),
						  preload("res://assets/wrong/Wrong_2.png"),
						  preload("res://assets/wrong/Wrong_3.png"),
						  preload("res://assets/wrong/Wrong_4.png"),
						  preload("res://assets/wrong/Wrong_5.png"),
						  preload("res://assets/wrong/Wrong_6.png"),
						  preload("res://assets/wrong/Wrong_7.png"),
						  preload("res://assets/wrong/Wrong_8.png"),
						  preload("res://assets/wrong/Wrong_9.png"),
						  preload("res://assets/wrong/Wrong_10.png"),
						  preload("res://assets/correct/Level_1_-_Kilu-Mari_reinlender.png"),
						]
var lv2_correct: float = 112.0
var lv2_wrong = [200.0, 60.0, 40.0, 190.0]
var lv2_texture_correct = preload("res://assets/correct/Level_1_-_Kilu-Mari_reinlender.png")
var lv2_song = preload("res://assets/music/lv1_Kilu Mari Reinlender clip.wav")
var lv2_song_long = preload("res://assets/music/lv1_Kilu long clip.wav")
var lv2_textures_wrong = [preload("res://assets/wrong/Wrong_1.png"),
						  preload("res://assets/wrong/Wrong_2.png"),
						  preload("res://assets/wrong/Wrong_3.png"),
						  preload("res://assets/wrong/Wrong_4.png"),
						  preload("res://assets/wrong/Wrong_5.png"),
						  preload("res://assets/wrong/Wrong_6.png"),
						  preload("res://assets/wrong/Wrong_7.png"),
						  preload("res://assets/wrong/Wrong_8.png"),
						  preload("res://assets/wrong/Wrong_9.png"),
						  preload("res://assets/wrong/Wrong_10.png"),
						  preload("res://assets/correct/Level_1_-_Kargus.png"),
						]
var lv3_correct: float = 82.0
var lv3_wrong = [200.0, 60.0, 40.0, 190.0]
var lv3_texture_correct = preload("res://assets/correct/Level_1_-_Paaveljoni_polka.png")
var lv3_song = preload("res://assets/music/lv1_Paaveljoni Polka clip.wav")
var lv3_song_long = preload("res://assets/music/lv1_Paaveljoni long clip.wav")
var lv3_textures_wrong = [preload("res://assets/wrong/Wrong_1.png"),
						  preload("res://assets/wrong/Wrong_2.png"),
						  preload("res://assets/wrong/Wrong_3.png"),
						  preload("res://assets/wrong/Wrong_4.png"),
						  preload("res://assets/wrong/Wrong_5.png"),
						  preload("res://assets/wrong/Wrong_6.png"),
						  preload("res://assets/wrong/Wrong_7.png"),
						  preload("res://assets/wrong/Wrong_8.png"),
						  preload("res://assets/wrong/Wrong_9.png"),
						  preload("res://assets/wrong/Wrong_10.png"),
						  preload("res://assets/correct/Level_1_-_Polka_Põdrajaht.png"),
						]
var lv4_correct: float = 75.0
var lv4_wrong = [200.0, 60.0, 40.0, 190.0]
var lv4_texture_correct = preload("res://assets/correct/Level_1_-_Polka_Põdrajaht.png")
var lv4_song = preload("res://assets/music/lv1_Polka Põdrajaht Clip.wav")
var lv4_song_long = preload("res://assets/music/lv1_Polka Põdrajaht long clip.wav")
var lv4_textures_wrong = [preload("res://assets/wrong/Wrong_1.png"),
						  preload("res://assets/wrong/Wrong_2.png"),
						  preload("res://assets/wrong/Wrong_3.png"),
						  preload("res://assets/wrong/Wrong_4.png"),
						  preload("res://assets/wrong/Wrong_5.png"),
						  preload("res://assets/wrong/Wrong_6.png"),
						  preload("res://assets/wrong/Wrong_7.png"),
						  preload("res://assets/wrong/Wrong_8.png"),
						  preload("res://assets/wrong/Wrong_9.png"),
						  preload("res://assets/wrong/Wrong_10.png"),
						  preload("res://assets/correct/Level_1_-_Paaveljoni_polka.png"),
						]
var lv21_correct: float = 67.0
var lv21_wrong = [200.0, 60.0, 40.0, 150.0]
var lv21_song = preload("res://assets/music/lv2_Jooksupolka clip.wav")
var lv21_texture_correct = preload("res://assets/correct/Level_2_-_Jooksupolka.png")
var lv21_song_long = preload("res://assets/music/lv2_Jooksupolka longer clip.wav")
var lv21_textures_wrong = [preload("res://assets/wrong/Wrong_1.png"),
						  preload("res://assets/wrong/Wrong_2.png"),
						  preload("res://assets/wrong/Wrong_3.png"),
						  preload("res://assets/wrong/Wrong_4.png"),
						  preload("res://assets/wrong/Wrong_5.png"),
						  preload("res://assets/wrong/Wrong_6.png"),
						  preload("res://assets/wrong/Wrong_7.png"),
						  preload("res://assets/wrong/Wrong_8.png"),
						  preload("res://assets/wrong/Wrong_9.png"),
						  preload("res://assets/wrong/Wrong_10.png"),
						  preload("res://assets/correct/Level_2_-_Kükitamistants.png"),
						]
var lv22_correct: float = 84.0
var lv22_wrong = [200.0, 60.0, 40.0, 190.0]
var lv22_texture_correct = preload("res://assets/correct/Level_2_-_Kükitamistants.png")
var lv22_song = preload("res://assets/music/lv2_Kukitamistants clip.wav")
var lv22_song_long = preload("res://assets/music/lv2_Kukitamistants long clip.wav")
var lv22_textures_wrong = [preload("res://assets/wrong/Wrong_1.png"),
						  preload("res://assets/wrong/Wrong_2.png"),
						  preload("res://assets/wrong/Wrong_3.png"),
						  preload("res://assets/wrong/Wrong_4.png"),
						  preload("res://assets/wrong/Wrong_5.png"),
						  preload("res://assets/wrong/Wrong_6.png"),
						  preload("res://assets/wrong/Wrong_7.png"),
						  preload("res://assets/wrong/Wrong_8.png"),
						  preload("res://assets/wrong/Wrong_9.png"),
						  preload("res://assets/wrong/Wrong_10.png"),
						  preload("res://assets/correct/Level_2_-_Jooksupolka.png"),
						]
var lv23_correct: float = 104.0
var lv23_wrong = [200.0, 60.0, 40.0, 190.0]
var lv23_texture_correct = preload("res://assets/correct/Level_2_-_Parmupilli_polka.png")
var lv23_song = preload("res://assets/music/lv2_Parmupilli Polka clip.wav")
var lv23_song_long = preload("res://assets/music/lv2_Parmupilli Polka longer clip.wav")
var lv23_textures_wrong = [preload("res://assets/wrong/Wrong_1.png"),
						  preload("res://assets/wrong/Wrong_2.png"),
						  preload("res://assets/wrong/Wrong_3.png"),
						  preload("res://assets/wrong/Wrong_4.png"),
						  preload("res://assets/wrong/Wrong_5.png"),
						  preload("res://assets/wrong/Wrong_6.png"),
						  preload("res://assets/wrong/Wrong_7.png"),
						  preload("res://assets/wrong/Wrong_8.png"),
						  preload("res://assets/wrong/Wrong_9.png"),
						  preload("res://assets/correct/Level_2_-_Virulaste_tants.png"),
						]
var lv24_correct: float = 83.0
var lv24_wrong = [200.0, 60.0, 40.0, 190.0]
var lv24_texture_correct = preload("res://assets/correct/Level_2_-_Virulaste_tants.png")
var lv24_song = preload("res://assets/music/lv2_Virulaste Tants Clip.wav")
var lv24_song_long = preload("res://assets/music/lv2_Virulaste Tants long Clip.wav")
var lv24_textures_wrong = [preload("res://assets/wrong/Wrong_1.png"),
						  preload("res://assets/wrong/Wrong_2.png"),
						  preload("res://assets/wrong/Wrong_3.png"),
						  preload("res://assets/wrong/Wrong_4.png"),
						  preload("res://assets/wrong/Wrong_5.png"),
						  preload("res://assets/wrong/Wrong_6.png"),
						  preload("res://assets/wrong/Wrong_7.png"),
						  preload("res://assets/wrong/Wrong_8.png"),
						  preload("res://assets/wrong/Wrong_9.png"),
						  preload("res://assets/wrong/Wrong_10.png"),
						  preload("res://assets/correct/Level_2_-_Parmupilli_polka.png"),
						]


var randomised_levels = [0, 1, 2, 3]
func _ready() -> void:
	self.add_child(level1.instantiate())
	randomised_levels.shuffle()
	print_tree_pretty()
	

var song_long;
var level_finished = true;
# reset this when lvl restarts
var lv_timer: float = 0.0
var correct_option_index = 0
var rng = RandomNumberGenerator.new()
var first_time = true
func _physics_process(delta: float) -> void:
	if first_time:
		await get_tree().create_timer(1.0).timeout
		first_time = false
	# Set up the level
	if level_finished:
		lv_timer += delta
		var correct: float
		var wrong = []
		var song
		var textures_wrong = []
		
		if !audio_player.is_playing() and lv_timer < 0.5:
			level = randomised_levels[true_level]

		match level:
			0: correct = lv1_correct; wrong = lv1_wrong.duplicate(); song = lv1_song.duplicate(); textures_wrong = lv1_textures_wrong.duplicate(); song_long = lv1_song_long
			1: correct = lv2_correct; wrong = lv2_wrong.duplicate(); song = lv2_song.duplicate(); textures_wrong = lv2_textures_wrong.duplicate(); song_long = lv2_song_long
			2: correct = lv3_correct; wrong = lv3_wrong.duplicate(); song = lv3_song.duplicate(); textures_wrong = lv3_textures_wrong.duplicate(); song_long = lv3_song_long
			3: correct = lv4_correct; wrong = lv4_wrong.duplicate(); song = lv4_song.duplicate(); textures_wrong = lv4_textures_wrong.duplicate(); song_long = lv4_song_long
		if stage == 1:
			match level:
				0: correct = lv21_correct; wrong = lv21_wrong.duplicate(); song = lv21_song.duplicate(); textures_wrong = lv21_textures_wrong.duplicate(); song_long = lv21_song_long
				1: correct = lv22_correct; wrong = lv22_wrong.duplicate(); song = lv22_song.duplicate(); textures_wrong = lv22_textures_wrong.duplicate(); song_long = lv22_song_long
				2: correct = lv23_correct; wrong = lv23_wrong.duplicate(); song = lv23_song.duplicate(); textures_wrong = lv23_textures_wrong.duplicate(); song_long = lv23_song_long
				3: correct = lv24_correct; wrong = lv24_wrong.duplicate(); song = lv24_song.duplicate(); textures_wrong = lv24_textures_wrong.duplicate(); song_long = lv24_song_long

		# this all only runs once
		if !audio_player.is_playing() and lv_timer < 0.5:
			print("Playing the song...")
			audio_player.stream = song
			audio_player.play()
		
		# skip below code if it's too early
		if lv_timer >= 2.5:
			# PLACE DOWN OPTIONS
			var correct_index = rng.randi_range(0, 3)
			correct_option_index = correct_index
			print("correct index: ", correct_index, " and correct BPM: ", correct)
			for x in range(0, 4):
				var this_texture;
				var this_bpm: float;
				# if this is the right option
				if x == correct_index:
					match level:
						0: this_texture = lv1_texture_correct
						1: this_texture = lv2_texture_correct
						2: this_texture = lv3_texture_correct
						3: this_texture = lv4_texture_correct
					if stage == 1:
						match level:
							0: this_texture = lv1_texture_correct
							1: this_texture = lv2_texture_correct
							2: this_texture = lv3_texture_correct
							3: this_texture = lv4_texture_correct
					this_bpm = correct
				# if this is the wrong option
				else:
					textures_wrong.shuffle()
					this_texture = textures_wrong[0]
					print(level, true_level)
					textures_wrong.remove_at(0)
					wrong.shuffle()
					this_bpm = wrong[0]
					# make sure we dont use this one again
					wrong.remove_at(0)
				
				var this_position: Vector2
				match x:
					0: this_position = Vector2(0.0*option_x_spacing, 0.0*option_y_spacing)
					1: this_position = Vector2(1.0*option_x_spacing, 0.0*option_y_spacing)
					2: this_position = Vector2(2.0*option_x_spacing, 0.0*option_y_spacing)
					3: this_position = Vector2(3.0*option_x_spacing, 0.0*option_y_spacing)
				var id = x

				add_option(this_bpm, this_position, id, this_texture)
				print("Added option of index ", x, " with BPM ", this_bpm)
			level_finished = false
	pass


func add_option(bpm: float, new_position: Vector2, id: int, texture) -> void:
	var new_option = option.instantiate()
	new_option.bpm = bpm
	new_option.identifier = id
	new_option.bobbing = bobbing
	new_option.get_child(0).get_child(0).texture = texture
	new_option.position = new_position
	option_container.add_child(new_option)

func was_selected(identifier: int):
	print("Selected option index: ", identifier)
	# empty the scene
	option_container.get_child(0).queue_free()
	option_container.get_child(1).queue_free()
	option_container.get_child(2).queue_free()
	option_container.get_child(3).queue_free()
	if identifier == correct_option_index:
		print("Correct option!")
		correct_guesses += 1
		audio_player.stream = song_long
		audio_player.play()
		var sleep_time = 0.0
		match level:
			0: sleep_time = 11.29
			1: sleep_time = 14.22
			2: sleep_time = 9.47
			3: sleep_time = 10.71
		if stage == 1:
			match level:
				0: sleep_time = 15.18
				1: sleep_time = 17.46
				2: sleep_time = 12.60
				3: sleep_time = 12.38
				
		var lamb1: Node2D = $"./level1/Lamb1"
		#lamb1.play("Crouching_win")
		
		await get_tree().create_timer(sleep_time).timeout
	else:
		print("Wrong option! You are forever banished")
		wrong_guesses += 1

	level_finished = true
	lv_timer = 0
	true_level += 1
	if true_level == 4:
		true_level = 0;
		if wrong_guesses < 3:
			stage += 1
			self.add_child(level2.instantiate())
		if stage == 2:
			get_tree().change_scene_to_file("res://scenes/credits_screen.tscn")
	print()
	print("Restarting the level!") # haha penis
	print()
