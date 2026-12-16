extends Control

var pair_index := 0

func _ready():
	$TimeLabel.text = "Time: " + GlobalState.get_time() + " s"
	$TimeLabel.add_theme_font_size_override("normal_font_size", 200)
	_update_display()
	$Button.pressed.connect(_on_Next_pressed)
	$LeftMiniContainer/LeftMiniHitbox.pressed.connect(_on_LeftMini_pressed)
	$RightMiniContainer/RightMiniHitbox.pressed.connect(_on_RightMini_pressed)
	$LeftValueButton.pressed.connect(func(): _open_value_panel("left"))
	$RightValueButton.pressed.connect(func(): _open_value_panel("right"))

	$LeftSuitButton.pressed.connect(func(): _open_suit_panel("left"))
	$RightSuitButton.pressed.connect(func(): _open_suit_panel("right"))
	
	$ValuePanel/ValueGrid/AButton.pressed.connect(func(): _on_value_icon_pressed("ace"))
	$ValuePanel/ValueGrid/B2.pressed.connect(func(): _on_value_icon_pressed("2"))
	$ValuePanel/ValueGrid/B3.pressed.connect(func(): _on_value_icon_pressed("3"))
	$ValuePanel/ValueGrid/B4.pressed.connect(func(): _on_value_icon_pressed("4"))
	$ValuePanel/ValueGrid/B5.pressed.connect(func(): _on_value_icon_pressed("5"))
	$ValuePanel/ValueGrid/B6.pressed.connect(func(): _on_value_icon_pressed("6"))
	$ValuePanel/ValueGrid/B7.pressed.connect(func(): _on_value_icon_pressed("7"))
	$ValuePanel/ValueGrid/B8.pressed.connect(func(): _on_value_icon_pressed("8"))
	$ValuePanel/ValueGrid/B9.pressed.connect(func(): _on_value_icon_pressed("9"))
	$ValuePanel/ValueGrid/B10.pressed.connect(func(): _on_value_icon_pressed("10"))
	$ValuePanel/ValueGrid/JButton.pressed.connect(func(): _on_value_icon_pressed("jack"))
	$ValuePanel/ValueGrid/QButton.pressed.connect(func(): _on_value_icon_pressed("queen"))
	$ValuePanel/ValueGrid/KButton.pressed.connect(func(): _on_value_icon_pressed("king"))
	
	$SuitPanel/SuitGrid/SpadesButton.pressed.connect(func(): _on_suit_icon_pressed("spades"))
	$SuitPanel/SuitGrid/HeartsButton.pressed.connect(func(): _on_suit_icon_pressed("hearts"))
	$SuitPanel/SuitGrid/ClubsButton.pressed.connect(func(): _on_suit_icon_pressed("clubs"))
	$SuitPanel/SuitGrid/DiamondsButton.pressed.connect(func(): _on_suit_icon_pressed("diamonds"))
	
# ---------------------------------------------------------
# DISPLAY UPDATE
# ---------------------------------------------------------
func _update_display():
	var left_i = pair_index * 2
	var right_i = left_i + 1

	var guess_left = GlobalState.get_guess(left_i)
	var guess_right = GlobalState.get_guess(right_i)

	# Actual cards
	$GuessLeft.texture = load(GlobalState.card_to_path(guess_left))
	$GuessRight.texture = load(GlobalState.card_to_path(guess_right))
	
	# Indicators
	_set_review_indicators(
		$LeftValueIndicator,
		$LeftSuitIndicator,
		guess_left
	)

	_set_review_indicators(
		$RightValueIndicator,
		$RightSuitIndicator,
		guess_right
	)
	
	# Mini navigation visibility
	$LeftMiniContainer.visible = pair_index > 0
	$RightMiniContainer.visible = pair_index < 25

	# LEFT MINI (previous pair)
	if $LeftMiniContainer.visible:
		var prev_pair = pair_index - 1

		var prev_left  = GlobalState.get_guess(prev_pair * 2)
		var prev_right = GlobalState.get_guess(prev_pair * 2 + 1)

		$LeftMiniContainer/LeftMiniLeftCard.texture = load(GlobalState.card_to_path(prev_left))

		$LeftMiniContainer/LeftMiniRightCard.texture = load(GlobalState.card_to_path(prev_right))


	# RIGHT MINI (next pair)
	if $RightMiniContainer.visible:
		var next_pair = pair_index + 1

		var next_left  = GlobalState.get_guess(next_pair * 2)
		var next_right = GlobalState.get_guess(next_pair * 2 + 1)

		$RightMiniContainer/RightMiniLeftCard.texture = load(GlobalState.card_to_path(next_left))

		$RightMiniContainer/RightMiniRightCard.texture = load(GlobalState.card_to_path(next_right))

# ---------------------------------------------------------
# INDICATOR LOGIC
# ---------------------------------------------------------
func _set_review_indicators(value_node, suit_node, guess):
	var guess_value = guess[0]
	var guess_suit = guess[1]

	value_node.texture = load("res://png/display/recall_previews/%s.png" % guess_value)
	suit_node.texture = load("res://png/display/recall_previews/%s.png" % guess_suit)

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
	get_tree().change_scene_to_file("res://scenes/Menu_Review.tscn")

# PopupPanels for selection

var editing_side = ""   # "left" or "right"
var editing_field = ""  # "value" or "suit"

func _open_value_panel(side):
	editing_side = side
	editing_field = "value"
	$ValuePanel.popup_centered()

func _open_suit_panel(side):
	editing_side = side
	editing_field = "suit"
	$SuitPanel.popup_centered()

func _on_value_icon_pressed(value):
	if editing_side == "left":
		GlobalState.set_guess_value(pair_index * 2, value)
	else:
		GlobalState.set_guess_value(pair_index * 2 + 1, value)

	$ValuePanel.hide()
	_update_display()

func _on_suit_icon_pressed(suit):
	if editing_side == "left":
		GlobalState.set_guess_suit(pair_index * 2, suit)
	else:
		GlobalState.set_guess_suit(pair_index * 2 + 1, suit)

	$SuitPanel.hide()
	_update_display()
