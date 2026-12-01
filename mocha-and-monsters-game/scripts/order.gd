class_name Order extends Food

var cup4oz = preload("res://assets/coffeecups_smallest.png")
var cup8oz = preload("res://assets/coffeecups_small.png")
var cup12oz = preload("res://assets/coffeecups_mid.png")
var cup16oz = preload("res://assets/coffeecups_large.png")
var cup20oz = preload("res://assets/coffeecups_largest.png")

var cup_textures = [cup4oz, cup8oz, cup12oz, cup16oz, cup20oz]

func _ready() -> void:
	name.is_empty()
	cup_size = null
	indgrediants = []
	liquid_ml = 0

## sets the order's desired cup size
func setCup(cup_list_index: int) -> void:
	$CupTexture.texture = cup_textures[cup_list_index]
	$CupTexture.flip_v = true
	$CupTexture.scale = Vector2(0.27, 0.27)
	print(cup_textures[cup_list_index])

## adds ingredients to the ingredients list
func addIngredient(ingredient) -> void:
	if indgrediants.size() > 3:
		print("cannot add more than 3 ingredients")
	else:
		indgrediants.append(ingredient)
	
