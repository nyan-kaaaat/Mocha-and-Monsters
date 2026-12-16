extends Node2D

var medusa = preload("res://scenes/character-scenes/character_1.tscn")
var kitty = preload("res://scenes/character-scenes/character_2.tscn")
var dog = preload("res://scenes/character-scenes/character_3.tscn")
var vampire = preload("res://scenes/character-scenes/character_4.tscn")

var order = preload("res://scenes/order.tscn")

var customer_instance
var order_instance = Order.new()

var customer_list = [medusa, kitty, dog, vampire]

func _ready() -> void:
	$CustomerSpawner.start()

func _process(_delta: float) -> void:
	# if the player gives the customer their food,
	# show their reaction and then start the despawn timer
	# for now the timer is only triggered after pressing enter
	if Input.is_action_just_pressed("ui_accept"):
		customer_instance.customer_opinion()
		customer_instance.toggle_desired_order_visibility()
		if customer_instance.compare_order(order_instance):
			$SpeechBubble/Happy.visible = true
		else:
			$SpeechBubble/Sad.visible = true
		get_node("Foreground").remove_child(order_instance)	
		$CustomerDespawner.start()

func give_customers_order(given_order: Order) -> void:
	# spawns the food onto the counter instead?
	if customer_instance != null:
		order_instance = order.instantiate()
		 # spawns order player created
		order_instance.ingredients = given_order.ingredients
		order_instance.setCup(given_order.cup_size)
		order_instance.make_final_drink()
		
		order_instance.position = Vector2(602, 520)
		order_instance.scale = Vector2(1.5, 1.5)
		get_node("Foreground").add_child(order_instance)
		customer_instance.give_order(given_order)
		

## spawns a customer if the cafe is empty
## and adds them to a group of customers, can only have 1 at a time
func _on_customer_spawner_timeout() -> void:
	if get_tree().get_nodes_in_group("customer").is_empty():
		# picks a random customer from the character list and spawns them
		var random_customer = randi_range(0, customer_list.size()-1)
		customer_instance = customer_list[random_customer].instantiate()
		add_child(customer_instance)
		add_to_group("customer")
		
		# transfer the customer's desired order to the main game scene
		# to create a order ticket for the kitchen
		get_parent().createTicket(customer_instance.desired_order)
		
		$SpeechBubble.visible = true
		customer_instance.toggle_desired_order_visibility()
		print("customer spawned")
	else:
		pass

## removes customer from the scene
func _on_customer_despawner_timeout() -> void:
	remove_child(customer_instance)
	remove_from_group("customer")
	order_instance = null
	$SpeechBubble.visible = false
	$SpeechBubble/Happy.visible = false
	$SpeechBubble/Sad.visible = false
	print("customer removed")
	$CustomerDespawner.stop()

func _on_submit_order_button_pressed() -> void:
		customer_instance.customer_opinion()
		customer_instance.toggle_desired_order_visibility()
		if customer_instance.compare_order(order_instance):
			$SpeechBubble/Happy.visible = true
		else:
			$SpeechBubble/Sad.visible = true
		get_node("Foreground").remove_child(order_instance)	
		$CustomerDespawner.start()
