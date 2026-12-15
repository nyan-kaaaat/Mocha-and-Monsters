class_name Order extends Food

var small = preload("res://assets/kitchen/MnM-small-cup-button.png")
var tall = preload("res://assets/kitchen/MnM-tall-cup-button.png")

var cup_textures = [small, tall]

func _ready() -> void:
	name.is_empty()

func ingredients_size() -> int:
	return ingredients.size()

## sets the order's desired cup size
func setCup(cup_list_index: int) -> void:
	if cup_list_index == 0:
		cup_size = "small"
	else:
		cup_size = "tall"
	$CupTexture.texture = cup_textures[cup_list_index]

## adds ingredients to the ingredients list
func addIngredient(ingredient) -> void:
	if ingredients_size() >= 3:
		print("cannot add more than 3 ingredients")
	else:
		ingredients.append(ingredient)
		print(ingredient + " added")
	
func make_final_drink() -> void:
	var coffee_drink_recipe = ["coffee"]
	var matcha_drink_recipe = ["matcha", "milk"]
	var chocolate_drink_recipe = ["chocolate", "coffee", "caramel"]
	var cookie_drink_recipe = ["coffee", "vanilla", "milk"]
	
	coffee_drink_recipe.sort()
	matcha_drink_recipe.sort()
	chocolate_drink_recipe.sort()
	cookie_drink_recipe.sort()
	ingredients.sort()
	
	if ingredients == coffee_drink_recipe and cup_size == "small":
		$FinalDrinkSprite.texture = preload("res://assets/kitchen/coffee.png")
		$CupTexture.visible = false
	elif ingredients == matcha_drink_recipe and cup_size == "small":
		$FinalDrinkSprite.texture = preload("res://assets/kitchen/matcha.png")
		$CupTexture.visible = false
	elif ingredients == chocolate_drink_recipe and cup_size == "tall":
		$FinalDrinkSprite.texture = preload("res://assets/kitchen/chocolate-drink.png")
		$CupTexture.visible = false
	elif ingredients == cookie_drink_recipe and cup_size == "small":
		$FinalDrinkSprite.texture = preload("res://assets/kitchen/cookie-drink.png")
		$CupTexture.visible = false
		
