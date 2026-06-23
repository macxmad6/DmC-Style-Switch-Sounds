extends Node

@onready var input_manager = $InputManager

func _on_SetHuman_pressed():
	input_manager.waiting_for_bind = true
	input_manager.bind_target = "human"

func _on_SetAngel_pressed():
	input_manager.waiting_for_bind = true
	input_manager.bind_target = "angel"

func _on_SetDemon_pressed():
	input_manager.waiting_for_bind = true
	input_manager.bind_target = "demon"
