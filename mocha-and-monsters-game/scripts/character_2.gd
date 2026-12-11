class_name Character2 extends Customer

func _ready() -> void:
	desired_order = Order.new()
	desired_order.ingredients = ["milk", "matcha"]
	desired_order.cup_size = "small"
