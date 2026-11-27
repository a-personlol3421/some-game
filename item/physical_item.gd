class_name PhysicalItem
extends RigidBody3D

@export var item_stack: ItemStack

func take(amount: int) -> ItemStack:
	if item_stack == null:
		return
	
	var new_amount := item_stack.amount - amount
	
	if new_amount <= 0:
		queue_free()
		return item_stack
	
	var new_stack := ItemStack.new()
	new_stack.amount -= amount
	item_stack.amount -= amount
	
	return new_stack

func collect() -> ItemStack:
	if item_stack == null:
		return
	
	queue_free()
	return item_stack

func add(amount: int):
	if item_stack == null:
		return
	
	item_stack.amount += amount
