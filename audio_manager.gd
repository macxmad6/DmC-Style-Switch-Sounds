extends Node

@onready var human = [
	$"../Audio/HumanSound1",
	$"../Audio/HumanSound2"
]

@onready var angel = [
	$"../Audio/AngelSound1",
	$"../Audio/AngelSound2"
]

@onready var demon = [
	$"../Audio/DemonSound1",
	$"../Audio/DemonSound2"
]

var current_mode := ""

func play_mode(mode: String):

	if mode == current_mode:
		return

	current_mode = mode

	_stop_all()

	match mode:
		"human":
			_play_random(human)

		"angel":
			_play_random(angel)

		"demon":
			_play_random(demon)


func _play_random(list):
	var chosen = list[randi() % list.size()]
	chosen.play()


func _stop_all():
	for group in [human, angel, demon]:
		for s in group:
			s.stop()
var master_bus := AudioServer.get_bus_index("Master")

func set_volume(value: float):
	AudioServer.set_bus_volume_db(master_bus, linear_to_db(value))
