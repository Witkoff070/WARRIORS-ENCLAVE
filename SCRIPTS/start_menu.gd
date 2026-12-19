extends Control

func _ready():
	$Center/VBox/StartButton.pressed.connect(start)
	
func start():
	get_tree().change_scene_to_file("res://SCENES/main.tscn")
