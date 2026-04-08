extends Control
@onready var gameover_sound = $AudioStreamPlayer

func _ready():
	gameover_sound.play()
	
func _on_replay_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://menuinici.tscn")
