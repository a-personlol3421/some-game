class_name ItemStack
extends Resource

@export var item_blueprint: Item
@export var amount: int
@export var max_amount: int

func add_to_stack(to_add: int):
	amount = min(max_amount, amount + to_add)

func remove_from_stack(to_remove: int):
	amount = max(1, amount - to_remove)
