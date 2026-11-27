class_name Entity
extends CharacterBody3D

@export var max_health: int = 100
@onready var health: int = max_health

var is_dead: bool = false

signal died
signal damage_taken(amount: int)
signal healed(amount: int)

func take_damage(amount: int):
	health = max(0, health - amount)
	damage_taken.emit(amount)
	
	if health == 0 and not is_dead:
		is_dead = true
		died.emit()

func heal(amount: int):
	health = min(max_health, health + amount)
	healed.emit(amount)
