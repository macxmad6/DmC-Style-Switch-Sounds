extends Node

@onready var audio = $"../AudioManager"

var current_mode := "human"

var key_map = {
	"human": null,
	"angel": null,
	"demon": null
}

var waiting_for_bind := false
var bind_target := ""

func _ready():
	print("INPUT MANAGER READY")
	load_settings()

func _process(_delta):
	print("PROCESS RUNNING")

	# الكنترولر (جاهز دائمًا)
	if Input.is_joy_button_pressed(0, JOY_BUTTON_DPAD_UP):
		_set_mode("human")

	elif Input.is_joy_button_pressed(0, JOY_BUTTON_DPAD_LEFT):
		_set_mode("angel")

	elif Input.is_joy_button_pressed(0, JOY_BUTTON_DPAD_RIGHT):
		_set_mode("demon")

	# الكيبورد (إذا تم تعيينه فقط لاحقًا)
	if key_map["human"] != null and Input.is_key_pressed(key_map["human"]):
		_set_mode("human")

	if key_map["angel"] != null and Input.is_key_pressed(key_map["angel"]):
		_set_mode("angel")

	if key_map["demon"] != null and Input.is_key_pressed(key_map["demon"]):
		_set_mode("demon")


func _set_mode(mode):

	if mode == current_mode:
		return

	current_mode = mode
	audio.play_mode(mode)


func load_settings():
	var file = FileAccess.open("res://settings.cfg", FileAccess.READ)
	if file == null:
		return

	var config = ConfigFile.new()
	var err = config.load("res://settings.cfg")

	if err != OK:
		return

	key_map["human"] = _parse_key(config.get_value("Keyboard", "human", "none"))
	key_map["angel"] = _parse_key(config.get_value("Keyboard", "angel", "none"))
	key_map["demon"] = _parse_key(config.get_value("Keyboard", "demon", "none"))


func _parse_key(value):
	if value == null:
		return null

	if value == "":
		return null

	if value == "\"\"":
		return null

	return OS.find_keycode_from_string(value)

func _unhandled_input(event):
	
	print("INPUT DETECTED")
	
	if waiting_for_bind:
		var key_name = ""

		if event is InputEventKey:
			key_name = OS.get_keycode_string(event.keycode)
			key_map[bind_target] = event.keycode

		elif event is InputEventJoypadButton:
			key_name = "JOY_" + str(event.button_index)
			key_map[bind_target] = event.button_index

		elif event is InputEventMouseButton:
			key_name = "MOUSE_" + str(event.button_index)
			key_map[bind_target] = event.button_index

		if key_name != "":
			print("Bound ", bind_target, " to ", key_name)
			_save_bind(bind_target, key_name)

		waiting_for_bind = false
		bind_target = ""
		


func _save_bind(target, key_name):
	var config = ConfigFile.new()
	config.load("res://settings.cfg")
	config.set_value("Keyboard", target, key_name)
	config.save("res://settings.cfg")
