extends Node

var deck: Array = []
var guesses: Array = []

var time: String

func set_time(i: float):
	time = "%.2f" % i

func get_time() -> String:
	return time

# ---------------------------------------------------------
# BUILD + SHUFFLE DECK
# ---------------------------------------------------------
func build_and_shuffle():
	_load_deck()
	deck.shuffle()

	# Initialize guesses to 52 items of ["blank", "blank"]
	guesses = []
	for i in range(deck.size()):
		guesses.append(["blank", "blank"])


func _load_deck():
	deck = []

	var suits = ["clubs", "diamonds", "hearts", "spades"]
	var values = ["ace", "2", "3", "4", "5", "6", "7", "8", "9", "10", "jack", "queen", "king"]

	for s in suits:
		for v in values:
			deck.append([v, s])


# ---------------------------------------------------------
# CARD/GUESS ACCESS
# ---------------------------------------------------------
func get_card(i: int) -> Array:
	if i >= 0 and i < deck.size():
		return deck[i]
	return []

func get_guess(i: int) -> Array:
	if i >= 0 and i < guesses.size():
		return guesses[i]
	return []

# ---------------------------------------------------------
# GUESS ACCESS / MODIFICATION
# ---------------------------------------------------------
func set_guess_value(i: int, value: String):
	if i >= 0 and i < guesses.size():
		guesses[i][0] = value

func set_guess_suit(i: int, suit: String):
	if i >= 0 and i < guesses.size():
		guesses[i][1] = suit

# ---------------------------------------------------------
# SCORING
# ---------------------------------------------------------
func get_score() -> int:
	var score = 0

	for i in range(deck.size()):
		var actual = deck[i]
		var guess = guesses[i]

		if guess[0] == actual[0] and guess[1] == actual[1]:
			score += 1

	return score


# ---------------------------------------------------------
# IMAGE PATH HELPERS
# ---------------------------------------------------------
func card_to_path(card: Array) -> String:
	var value = card[0]
	var suit = card[1]
	return "res://png/cards/%s_of_%s.png" % [value, suit]
