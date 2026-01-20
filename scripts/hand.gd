extends Node2D

@onready var card = preload("res://scenes/card.tscn")

var card1
var card2
var card3

#need to add collision with mouse cursor for hovering animation
func _ready():
	card1 = card.instantiate()
	card2 = card.instantiate()
	card3 = card.instantiate()
	self.add_child(card1)
	self.add_child(card2)
	self.add_child(card3)
	
	card2.global_position.x = card1.global_position.x + 80
	card3.global_position.x = card2.global_position.x + 80
