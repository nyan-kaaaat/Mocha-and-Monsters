class_name Order extends Food

var small = preload("res://assets/coffeecups_small.png")
var tall = preload("res://assets/coffeecups_large.png")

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
	$CupTexture.flip_v = true

## adds ingredients to the ingredients list
func addIngredient(ingredient) -> void:
	if ingredients_size() >= 3:
		print("cannot add more than 3 ingredients")
	else:
		ingredients.append(ingredient)
		print(ingredient + " added")
	
func make_final_drink() -> void:
	if ingredients == ["coffee bean"] and cup_size == "small":
		$FinalDrinkSprite.texture = preload("res://assets/kitchen/coffee.png")
	elif ingredients == ["matcha", "milk"] and cup_size == "small":
		$FinalDrinkSprite.texture = preload("res://assets/kitchen/matcha.png")
	elif ingredients == ["chocolate", "milk", "cube"] and cup_size == "tall":
		$FinalDrinkSprite.texture = preload("res://assets/kitchen/chocolate-drink.png")
		
