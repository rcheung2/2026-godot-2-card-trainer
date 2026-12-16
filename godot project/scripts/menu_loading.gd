extends Control

func _loading_done():
	get_tree().change_scene_to_file("res://scenes/Menu_Preview.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	GlobalState.build_and_shuffle()
	_loading_done()
