extends Control
signal guess_time

@export var spawner: Node
@export var clipboard: TextureButton
@export var panel: Panel
@export var panel_timer: Timer
@export var dialogue_choices: VBoxContainer

@export var tablet: Control
@export var tablet_button: TextureButton

@export var minutes_bar: ProgressBar

var dialogue_resource = load("res://dialogue/prototype_dialogue.dialogue")

var curr_candidate
var curr_candi

var tablet_visible = false
var tablet_cooldown = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tablet.connect("closed", tablet_visibility_toggle)
	tablet.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.hide()
	curr_candidate = spawner.candidates.pick_random()
	curr_candi = curr_candidate.scene.instantiate()
	add_child(curr_candi)
	Global.curr_candidate = curr_candidate.name
	Global.curr_star = curr_candidate.star_sign
	curr_candi.show()
	curr_candi.global_position = Vector2(170,50)

	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_pressed(num: int) -> void:
	Global.curr_question = curr_candidate.response[num]
	_init_dialogue()
	minutes_bar.value -= 10
	

func _init_dialogue() -> void:
	panel.hide()
	clipboard.show()
	DialogueManager.show_dialogue_balloon(dialogue_resource, "answer")
	await DialogueManager.dialogue_ended
	if minutes_bar.value == 0:
		tablet.process_mode = Node.PROCESS_MODE_ALWAYS
		get_tree().paused = true
		tablet.show()
		tablet_visible = true
		guess_time.emit()

func tablet_visibility_toggle() -> void:
	tablet_button.show()


func _on_clipboard_pressed() -> void:
	clipboard.hide()
	panel.show()


func _on_xbutton_pressed() -> void:
	clipboard.show()
	panel.hide()


func _on_tablet_pressed() -> void:
	tablet.show()
	tablet_button.hide()
