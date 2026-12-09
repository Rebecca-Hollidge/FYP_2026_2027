extends HSlider


# Called when the node enters the scene tree for the first time.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
var main_music: String 
var bus_index: int
func _ready() -> void:
	bus_index = AudioServer.get_bus_index(main_music) 
	
func _on_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(
		bus_index,
		linear_to_db(value)
	)
