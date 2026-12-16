extends Node2D

var order_instance = null
var order = preload("res://scenes/order.tscn")

# Note: erase ticket order when customer leaves

func _process(_delta: float) -> void:
	if order_instance != null:
		order_instance.make_final_drink()
	if Input.is_action_just_pressed("ui_accept"):
		get_parent().transfer_order(order_instance)
		
		reset_checklist()
		remove_child(order_instance)
		remove_from_group("orders")
		order_instance = null

func spawnCup(cup: int) -> void:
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
	var checklist = [$UI/TicketOrder/Ingredient1, $UI/TicketOrder/Ingredient2, $UI/TicketOrder/Ingredient3]
	var count = 0
	
	if customer_order.cup_size == "small":
		$UI/TicketOrder/RequiredCup.texture = preload("res://assets/kitchen/MnM-small-cup-button.png")
	else:
		$UI/TicketOrder/RequiredCup.texture = preload("res://assets/kitchen/MnM-tall-cup-button.png")
	
	for ingredient in customer_order.ingredients:
		checklist[count].text = ingredient
		count += 1
	print("ticket made")

## whenever an ingredient is added to the order, loop through
## the checklist to see if it's what the customer wants
func check_list(ingredient_string: String) -> void:
	var checklist = [$UI/TicketOrder/Ingredient1, $UI/TicketOrder/Ingredient2, $UI/TicketOrder/Ingredient3]
	if order_instance != null:
		if order_instance.ingredients_size() <= 3:
			for checkbox in checklist:
				if checkbox.text == ingredient_string:
					checkbox.button_pressed = true

func reset_checklist() -> void:
	var checklist = [$UI/TicketOrder/Ingredient1, $UI/TicketOrder/Ingredient2, $UI/TicketOrder/Ingredient3]
	$UI/TicketOrder/RequiredCup.texture = null
	for each in checklist:
		each.text = ""
		each.button_pressed = false

# the buttons on the ingredients shelf node
func _on_caramel_syrup_button_pressed() -> void:
	addIngredient("caramel")
	check_list("caramel")

func _on_vanilla_syrup_button_pressed() -> void:
	addIngredient("vanilla")
	check_list("vanilla")

func _on_chocolate_syrup_button_pressed() -> void:
	addIngredient("chocolate")
	check_list("chocolate")

func _on_coffee_beans_pressed() -> void:
	addIngredient("coffee")
	check_list("coffee")

func _on_matcha_pressed() -> void:
	addIngredient("matcha")
	check_list("matcha")

func _on_milk_pressed() -> void:
	addIngredient("milk")
	check_list("milk")

# coffe grinder buttons
func _on_cup_size_small_pressed() -> void:
	# create cup object and change this to reflect the new
	# object later
	spawnCup(0)

func _on_cup_size_large_pressed() -> void:
	spawnCup(1)

# manipulates the visibility of the order ticket
func _on_ticket_order_button_pressed() -> void:
	$UI/TicketOrder.visible = !$UI/TicketOrder.visible


func _on_trash_button_pressed() -> void:
	if order_instance != null:
		remove_child(order_instance)
		remove_from_group("orders")
		order_instance = null
		print("order trashed")
