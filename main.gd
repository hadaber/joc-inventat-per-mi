extends Node2D

@onready var time_label = $CanvasLayer/TimeLabel

var time_left = 85  

func _ready():
	time_label.text = "⏱️ Temps: " + str(int(time_left))

func _process(delta):
	time_left -= delta
	time_label.text = "⏱️ Temps: " + str(int(time_left))
	
	if time_left <= 0:
		print("TEMPS ACABAT")
		get_tree().change_scene_to_file("res://gameover.tscn")



func _on_exit_body_entered(body):
	if body.name == "player":
		print("HAS GUANYAT!!!")
		get_tree().change_scene_to_file("res://hasguanyat.tscn")
