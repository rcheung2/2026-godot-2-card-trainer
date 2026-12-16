extends Control

func _gui_input(event):
	if event is InputEventMouseButton and event.pressed:
		get_tree().change_scene_to_file("res://scene_with_cards/PreviewScene.tscn")


# Called when the node enters the scene tree for the first time.
func _ready():
	mouse_filter = Control.MOUSE_FILTER_STOP

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
