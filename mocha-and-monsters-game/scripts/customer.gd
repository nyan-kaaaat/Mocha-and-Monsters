class_name Customer extends Node2D

var desired_order = Order.new()
var given_order = Order.new()

func give_order(order) -> void:
	# give customer order object
	given_order = order

## if the given order matches what the customer wants, 
## return true
func compare_order(order: Order) -> bool:
	if order != null:
		given_order.sort()
		desired_order.sort()
		if order.ingredients == desired_order.ingredients and order.cup_size == desired_order.cup_size:
			return true
		return false
	return false

func customer_opinion() -> void:
	if compare_order(given_order) == true:
		$AnimatedSprite2D.play("happy")
		print("customer happy :D")
	else:
		$AnimatedSprite2D.play("angry")
		print("customer disappointed")

func _on_collision_shape_2d_child_entered_tree(node: Node) -> void:
	if node.is_in_group("order"):
		give_order(node)
		compare_order(self.order)
