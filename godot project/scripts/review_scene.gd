extends Control

var pair_index := 0

func _ready():
	$TimeLabel.text = "Time: " + GlobalState.get_time() + " s"
	$TimeLabel.add_theme_font_size_override("normal_font_size", 200)
	$ScoreLabel.add_theme_font_size_override("normal_font_size", 200)
	_update_score()
	_update_display()
	$Button.pressed.connect(_on_Next_pressed)
	$LeftMiniContainer/LeftMiniHitbox.pressed.connect(_on_LeftMini_pressed)
	$RightMiniContainer/RightMiniHitbox.pressed.connect(_on_RightMini_pressed)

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
	

	# Indicators
	_set_review_indicators(
		$LeftValueIndicator,
		$LeftSuitIndicator,
		actual_left,
		guess_left
	)

	_set_review_indicators(
		$RightValueIndicator,
		$RightSuitIndicator,
		actual_right,
		guess_right
	)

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
# INDICATOR LOGIC
# ---------------------------------------------------------
func _set_review_indicators(value_node, suit_node, actual, guess):
	var actual_value = actual[0]
	var actual_suit = actual[1]
	var guess_value = guess[0]
	var guess_suit = guess[1]

	# VALUE INDICATOR
	if guess_value == actual_value:
		value_node.texture = load("res://png/display/review_correct/%s.png" % guess_value)
	else:
		if guess_value == "blank":
			value_node.texture = load("res://png/display/review_incorrect/blank.png")
		else:
			value_node.texture = load("res://png/display/review_incorrect/%s.png" % guess_value)

	# SUIT INDICATOR
	if guess_suit == actual_suit:
		suit_node.texture = load("res://png/display/review_correct/%s.png" % guess_suit)
	else:
		if guess_suit == "blank":
			suit_node.texture = load("res://png/display/review_incorrect/blank.png")
		else:
			suit_node.texture = load("res://png/display/review_incorrect/%s.png" % guess_suit)

# ---------------------------------------------------------
# SCORE
# ---------------------------------------------------------
func _update_score():
	var score = GlobalState.get_score()
	$ScoreLabel.text = "Score: %d / 52" % score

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
	get_tree().change_scene_to_file("res://scenes/Menu_Loading.tscn")
