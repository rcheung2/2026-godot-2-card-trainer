extends Control

var pair_index := 0
var elapsed_time: float = 0.0

func _ready():
	$TimeLabel.add_theme_font_size_override("normal_font_size", 200)
	# set up the thing
	$Button.pressed.connect(_on_Next_pressed)
	$LeftMiniContainer/LeftMiniHitbox.pressed.connect(_on_LeftMini_pressed)
	$RightMiniContainer/RightMiniHitbox.pressed.connect(_on_RightMini_pressed)
	# reset the timer and show the cards
	elapsed_time = 0.0
	_update_display()

func _process(delta: float) -> void:
	elapsed_time += delta
	$TimeLabel.text = "Time: " + "%.2f" % elapsed_time + " s"

# ---------------------------------------------------------
# DISPLAY UPDATE
# ---------------------------------------------------------
func _update_display():
	var left_i = pair_index * 2
	var right_i = left_i + 1

	var actual_left = GlobalState.get_card(left_i)
	var actual_right = GlobalState.get_card(right_i)

	var guess_left = GlobalState.get_guess(left_i)
	var guess_right = GlobalState.get_guess(right_i)

	# Actual cards
	$ActualLeft.texture = load(GlobalState.card_to_path(actual_left))
	$ActualRight.texture = load(GlobalState.card_to_path(actual_right))
	
	# Mini navigation visibility
	$LeftMiniContainer.visible = pair_index > 0
	$RightMiniContainer.visible = pair_index < 25

	# LEFT MINI (previous pair)
	if $LeftMiniContainer.visible:
		var prev_pair = pair_index - 1

		var prev_left  = GlobalState.get_card(prev_pair * 2)
		var prev_right = GlobalState.get_card(prev_pair * 2 + 1)

		$LeftMiniContainer/LeftMiniLeftCard.texture = load(GlobalState.card_to_path(prev_left))

		$LeftMiniContainer/LeftMiniRightCard.texture = load(GlobalState.card_to_path(prev_right))


	# RIGHT MINI (next pair)
	if $RightMiniContainer.visible:
		var next_pair = pair_index + 1

		var next_left  = GlobalState.get_card(next_pair * 2)
		var next_right = GlobalState.get_card(next_pair * 2 + 1)

		$RightMiniContainer/RightMiniLeftCard.texture = load(GlobalState.card_to_path(next_left))

		$RightMiniContainer/RightMiniRightCard.texture = load(GlobalState.card_to_path(next_right))

# ---------------------------------------------------------
# NAVIGATION
# ---------------------------------------------------------
func _on_LeftMini_pressed():
	if pair_index > 0:
		pair_index -= 1
		_update_display()

func _on_RightMini_pressed():
	if pair_index < 25:
		pair_index += 1
		_update_display()


# ---------------------------------------------------------
# NEXT BUTTON
# ---------------------------------------------------------
func _on_Next_pressed():
	# log the timer
	GlobalState.set_time(elapsed_time)
	# go to the next scene
	get_tree().change_scene_to_file("res://scenes/Menu_Recall.tscn")
