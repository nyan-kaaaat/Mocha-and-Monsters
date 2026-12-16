extends Control

func createTicket(customer_order: Order) -> void:
	var checklist = [$Ingredient1, $Ingredient2, $Ingredient3]
	var count = 0
	if customer_order.cup_size == "small":
		$RequiredCup.texture = preload("res://assets/kitchen/MnM-small-cup-button.png")
	else:
		$RequiredCup.texture = preload("res://assets/kitchen/MnM-tall-cup-button.png")
	
	for ingredient in customer_order.ingredients:
		checklist[count].text = ingredient
		count += 1
	print("ticket made")

## whenever an ingredient is added to the order, loop through
## the checklist to see if it's what the customer wants
func check_list(ingredient_string: String, order: Order) -> void:
	var checklist = [$Ingredient1, $Ingredient2, $Ingredient3]
	if order != null:
		for checkbox in checklist:
			if checkbox.text == ingredient_string:
				checkbox.button_pressed = true

func reset_checklist() -> void:
	$RequiredCup.texture = null
	reset_checkbox_texts()
	uncheck_checkboxes()

func reset_checkbox_texts():
	var checklist = [$Ingredient1, $Ingredient2, $Ingredient3]
	for box in checklist:
		box.text = ""

func uncheck_checkboxes():
	var checklist = [$Ingredient1, $Ingredient2, $Ingredient3]
	for box in checklist:
		box.button_pressed = false
