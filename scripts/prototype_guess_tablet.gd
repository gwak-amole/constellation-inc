extends Control
signal closed

@export var parent_window: Control
@export var x_button: TextureButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	parent_window.connect("guess_time", disable_x)
	x_button.show()
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	hide()
	closed.emit()


func _on_star_pressed(sign: String) -> void:
	if sign == Global.curr_star:
		print("Correct " + sign + " " + Global.curr_star)
	else:
		print("Incorrect " + sign + " " + Global.curr_star)

func disable_x():
	x_button.process_mode = PROCESS_MODE_DISABLED
	x_button.hide()
