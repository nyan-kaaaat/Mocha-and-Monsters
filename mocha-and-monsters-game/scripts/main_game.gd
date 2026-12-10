extends Node2D

var front_counter_scene = preload("res://scenes/front_counter.tscn").instantiate()
var kitchen_scene = preload("res://scenes/kitchen.tscn").instantiate()

# player first spawns in the front counter scene
func _ready() -> void:
	get_tree().current_scene.add_child(front_counter_scene)

func _process(_delta: float) -> void:
	# player switches to the kitchen scene
	if Input.is_action_pressed("ui_left"):
		get_tree().current_scene.remove_child(front_counter_scene)
		get_tree().current_scene.add_child(kitchen_scene)
	# player switches to the front counter scene
	elif Input.is_action_pressed("ui_right"):
		get_tree().current_scene.remove_child(kitchen_scene)
		get_tree().current_scene.add_child(front_counter_scene)
