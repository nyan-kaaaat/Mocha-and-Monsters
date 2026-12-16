extends Node2D

var order_instance = null
var order = preload("res://scenes/order.tscn")

# Note: erase ticket order when customer leaves

func _process(_delta: float) -> void:
	if order_instance != null:
		order_instance.make_final_drink()
	if Input.is_action_just_pressed("ui_accept"):
		get_parent().transfer_order(order_instance)
		
		$UI/TicketOrder.reset_checklist()
		remove_child(order_instance)
		remove_from_group("orders")
		order_instance = null

func spawnCup(cup: String) -> void:
	if get_tree().get_nodes_in_group("orders").is_empty():
		spawnOrder()
		order_instance.setCup(cup)
		print("cup spawned")
	elif !order_instance.ingredients.is_empty():
		print("error: cup is not empty, so cup size cannot be changed")
	else:
		order_instance.setCup(cup)

func spawnOrder() -> void:
	order_instance = order.instantiate()
	order_instance.position = Vector2(602, 343.0)
	add_child(order_instance)
	add_to_group("orders")
	print("order spawned")

func addIngredient(ingredient: String) -> void:
	if order_instance != null:
		order_instance.addIngredient(ingredient)
		#if order_instance.ingredients_size() < 3:
			#$UI/TicketOrder/Label.text += ingredient + ", "
	else:
		print("no order created")

func createTicket(customer_order: Order) -> void:
	$UI/TicketOrder.createTicket(customer_order)

# the buttons on the ingredients shelf node
func _on_caramel_syrup_button_pressed() -> void:
	addIngredient("caramel")
	$UI/TicketOrder.check_list("caramel", order_instance)

func _on_vanilla_syrup_button_pressed() -> void:
	addIngredient("vanilla")
	$UI/TicketOrder.check_list("vanilla", order_instance)

func _on_chocolate_syrup_button_pressed() -> void:
	addIngredient("chocolate")
	$UI/TicketOrder.check_list("chocolate", order_instance)

func _on_coffee_beans_pressed() -> void:
	addIngredient("coffee")
	$UI/TicketOrder.check_list("coffee", order_instance)

func _on_matcha_pressed() -> void:
	addIngredient("matcha")
	$UI/TicketOrder.check_list("matcha", order_instance)

func _on_milk_pressed() -> void:
	addIngredient("milk")
	$UI/TicketOrder.check_list("milk", order_instance)

# coffe grinder buttons
func _on_cup_size_small_pressed() -> void:
	# create cup object and change this to reflect the new
	# object later
	spawnCup("small")

func _on_cup_size_large_pressed() -> void:
	spawnCup("tall")

# manipulates the visibility of the order ticket
func _on_ticket_order_button_pressed() -> void:
	$UI/TicketOrder.visible = !$UI/TicketOrder.visible


func _on_trash_button_pressed() -> void:
	if order_instance != null:
		remove_child(order_instance)
		remove_from_group("orders")
		order_instance = null
		$UI/TicketOrder.uncheck_checkboxes()
		print("order trashed")

func _on_submit_order_button_pressed() -> void:
		get_parent().transfer_order(order_instance)
		
		$UI/TicketOrder.reset_checklist()
		remove_child(order_instance)
		remove_from_group("orders")
		order_instance = null
