extends Node2D

const CARD_SUIT = CardEnum.CARD_SUIT
const CARD_VALUE = CardEnum.CARD_VALUE
const CARD_SCENE = preload("res://scenes/card_visual.tscn")

@onready var label = $Label
@onready var bet_button = $Bet
@onready var stop_button = $Stop
@onready var restart_button = $Continue
@onready var bot_timer = $Timer
@onready var p_win_label = $"Player Victory"
@onready var b_win_label = $"Bot Victory"

var turn = 0
var player_points = 0
var bot_points = 0

var player_wins = 0:
	set(value):
		player_wins = value
		p_win_label.text = "Você: " + str(player_wins)
		
var bot_wins = 0:
	set(value):
		bot_wins = value
		b_win_label.text = "Casa: " + str(bot_wins)
		
var current_points :float = 0: 
	set(value):
		current_points = value
		label.text = "Pontos: " + str(current_points)
		
var deck :Array[Card] = []
var used_deck :Array[Card] = []
var active_cards :Array[Node2D] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var card :Card
	for suit in CARD_SUIT.values():
		for value in CARD_VALUE.values():
			if [7, 8, 9].has(value):
				continue
			card = Card.new(value as CARD_VALUE, suit as CARD_SUIT)
			deck.push_front(card)
	deck.shuffle()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func play_bot_turn() -> void:
	bot_timer.start()
	await bot_timer.timeout
	while true:
		insert_card()
		bot_timer.start()
		await bot_timer.timeout
		
		if current_points >= 7.5: break
		
		if current_points > player_points:
			var x = randi_range(1, 5)
			if x <= 3: break
	
	bot_points = current_points
	clear_cards()
	decide_winner()
	turn = 0
	bet_button.visible = true
	stop_button.visible = true

func decide_winner():
	var p_abs = abs(player_points - 7.5)
	var b_abs = abs(bot_points - 7.5)
	
	if p_abs < b_abs || bot_points > 7.5:
		player_wins += 1
	elif b_abs < p_abs:
		bot_wins += 1
	player_points = 0
	bot_points = 0

func inst_card(card: Card):
	var new_card = CARD_SCENE.instantiate()
	new_card.position = get_card_pos()
	var path = "res://assets/cards/" + card.get_image_name() + ".png"
	var txt = ResourceLoader.load(path)
	add_child(new_card)
	new_card.sprite.rotation = randf_range(-0.2, 0.2)
	new_card.sprite.texture = txt
	active_cards.push_back(new_card)

func get_card_pos() -> Vector2:
	var size = active_cards.size()
	if size == 0:
		return Vector2(-240, 0)
	var last_card = active_cards[size - 1]
	return Vector2(last_card.position.x + 50, randi_range(-10, 10))

func clear_cards() -> void:
	current_points = 0
	for scene in active_cards:
		scene.queue_free()
	active_cards = []
	deck.append_array(used_deck)
	used_deck = []
	deck.shuffle()

func insert_card() -> void:
	var card = deck.pop_front()
	used_deck.push_front(card)
	inst_card(card)
	current_points += card.points

# Bet Button
func _on_button_pressed() -> void:
	if turn != 0: return
	insert_card()
	
	if current_points > 7.5:
		bet_button.visible = false
		stop_button.visible = false
		restart_button.visible = true
	elif current_points == 7.5:
		bet_button.visible = false
		stop_button.visible = false
		player_points = current_points
		clear_cards()
		turn = 1
		play_bot_turn()
	
# Stop Button
func _on_stop_pressed() -> void:
	bet_button.visible = false
	stop_button.visible = false
	player_points = current_points
	clear_cards()
	turn = 1
	play_bot_turn()

# Continue Button
func _on_restart_pressed() -> void:
	player_points = 0
	bot_points = 0
	bot_wins += 1
	clear_cards()
	bet_button.visible = true
	stop_button.visible = true
	restart_button.visible = false
