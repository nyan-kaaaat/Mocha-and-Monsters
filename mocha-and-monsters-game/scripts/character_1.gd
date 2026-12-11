class_name Character1 extends Customer

func _ready() -> void:
	desired_order = Order.new()
	desired_order.ingredients = ["coffee bean", "chocolate", "ice"]
	desired_order.cup_size = "tall"
