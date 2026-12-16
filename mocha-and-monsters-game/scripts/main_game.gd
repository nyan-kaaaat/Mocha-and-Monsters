extends Node2D

var front_counter_scene = preload("res://scenes/front_counter.tscn").instantiate()
var kitchen_scene = preload("res://scenes/kitchen.tscn").instantiate()

# To do list for this scene
# - transfer customer's desired order from front counter to kitchen ticket
# - transfer order player created to the front counter
# 	- spawn player to the front counter scene (maybe?)

# player first spawns in the front counter scene
func _ready() -> void:
	get_tree().current_scene.add_child(front_counter_scene)

func move_to_kitchen() -> void:
		get_tree().current_scene.remove_child(front_counter_scene)
		get_tree().current_scene.add_child(kitchen_scene)

func move_to_front_counter() -> void:
		get_tree().current_scene.remove_child(kitchen_scene)
		get_tree().current_scene.add_child(front_counter_scene)	

func _process(_delta: float) -> void:
	# player switches to the kitchen scene
	if Input.is_action_pressed("ui_left"):
		move_to_kitchen()
	# player switches to the front counter scene
	elif Input.is_action_pressed("ui_right"):
		move_to_front_counter()

func transfer_order(customer_order: Order) -> void:
	front_counter_scene.give_customers_order(customer_order)
	move_to_front_counter()

func createTicket(customer_order: Order) -> void:
	kitchen_scene.createTicket(customer_order)


func _on_kitchen_button_pressed() -> void:
	move_to_kitchen()

func _on_front_counter_button_pressed() -> void:
	move_to_front_counter()
