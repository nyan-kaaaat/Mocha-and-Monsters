class_name Character3 extends Customer

func _ready() -> void:
	desired_order = Order.new()
	desired_order.ingredients = ["coffee bean", "milk", "flower"]
	desired_order.cup_size = "small"
