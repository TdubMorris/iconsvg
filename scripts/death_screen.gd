extends Control

func _ready():
	await get_tree().create_timer(0.5).timeout
	Globals.score = 0
	get_tree().change_scene_to_file("res://scenes/level.tscn")
