extends HSlider

func _ready():
	value = 100
	set_volume(value)

@warning_ignore("shadowed_variable_base_class")
func _on_value_changed(value):
	set_volume(value)

@warning_ignore("shadowed_variable_base_class")
func set_volume(value):
	var db = lerp(-80, 0, value / 100.0)
	var bus_index = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus_index, db)
