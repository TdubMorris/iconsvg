extends Control

@onready var label = $MarginContainer/HBoxContainer/Label

func _process(delta: float) -> void:
	label.text = "Score : " + str(Globals.score)
