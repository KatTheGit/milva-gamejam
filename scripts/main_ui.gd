extends Control
@export var audio_player: AudioStreamPlayer2D


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/credits_screen.tscn")

func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_play_button_mouse_entered() -> void:
	audio_player.stream = preload("res://assets/menus/Button 1.wav")
	audio_player.play()

func _on_credits_button_mouse_entered() -> void:
	audio_player.stream = preload("res://assets/menus/Button 2.wav")
	audio_player.play()

func _on_exit_button_mouse_entered() -> void:
	audio_player.stream = preload("res://assets/menus/Button 3.wav")
	audio_player.play()
