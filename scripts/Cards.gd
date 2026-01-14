class_name Card

const CARD_VALUE = CardEnum.CARD_VALUE
const CARD_SUIT = CardEnum.CARD_SUIT
const half_points = [CARD_VALUE.JACK, CARD_VALUE.QUEEN, CARD_VALUE.KING]
const value_names = ["ace", "2", "3", "4", "5", "6", "7", "8", "9", "10", "jack", "queen", "king"]
const suit_names = ["clubs", "spades", "hearts", "diamonds"]

var points :float
var value :CARD_VALUE
var suit :CARD_SUIT

func _init(v :CARD_VALUE, s :CARD_SUIT):
	value = v
	suit = s
	points = get_points()
	
func get_points() -> float:
	if half_points.has(value):
		return 0.5
	return value + 1
	
func get_image_name() -> String:
	var path_name
	var v_name = value_names[value]
	var s_name = suit_names[suit]
	path_name = v_name + "_of_" + s_name
	return path_name
