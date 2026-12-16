class_name Customer extends Node2D

var desired_order = Order.new()
var given_order = Order.new()

func _ready() -> void:
	$AnimatedSprite2D.play("default")

func give_order(order) -> void:
	# give customer order object
	given_order = order

## if the given order matches what the customer wants, 
## return true
func compare_order(order) -> bool:
	if order != null:
		given_order.ingredients.sort()
		desired_order.ingredients.sort()
		if order.ingredients == desired_order.ingredients and order.cup_size == desired_order.cup_size:
			return true
		return false
	return false

func customer_opinion() -> void:
	if compare_order(given_order):
		$AnimatedSprite2D.play("happy")
		print("customer happy :D")
	else:
		$AnimatedSprite2D.play("sad")
		print("customer disappointed")

func toggle_desired_order_visibility() -> void:
	$DesiredOrder.visible = !$DesiredOrder.visible
