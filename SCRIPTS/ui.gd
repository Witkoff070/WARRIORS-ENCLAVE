extends CanvasLayer
@export_file("*.tscn") var next_level = ""

func _ready():
	$WinPanel.hide()
	$WinPanel/Center/VBox/NextButton.pressed.connect(go_next)
	$WinPanel/Center/VBox/RestartButton.pressed.connect(restart)
	$MenuButton.pressed.connect(go_menu)
	
func show_win():
	$WinPanel.show()
	
func go_next():
	if next_level != "":
		get_tree().change_scene_to_file(next_level)
		
func restart():
		get_tree().reload_current_scene()
func go_menu():
	get_tree().change_scene_to_file("res://SCENES/start_menu.tscn")
