extends Control
signal guess_time

@export var spawner: Node
@export var panel: Panel
@export var panel_timer: Timer
@export var dialogue_choices: VBoxContainer

@export var tablet_button: TextureRect
@export var tablet: Control

@export var minutes_bar: ProgressBar

var dialogue_resource = load("res://dialogue/prototype_dialogue.dialogue")

var curr_candidate
var curr_candi

var panel_visible = false
var panel_cooldown = false

var tablet_visible = false
var tablet_cooldown = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tablet.connect("closed", tablet_visibility_toggle)
	curr_candidate = spawner.candidates.pick_random()
	curr_candi = curr_candidate.scene.instantiate()
	add_child(curr_candi)
	Global.curr_candidate = curr_candidate.name
	Global.curr_star = curr_candidate.star_sign
	curr_candi.show()
	curr_candi.global_position = Vector2(200,100)

	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_panel_gui_input(event: InputEvent) -> void:
	if !panel_cooldown:
		if event is InputEventMouseButton:
			if !panel_visible:
				panel.global_position = Vector2(0,325)
			else:
				panel.global_position = Vector2(-308,325)
			panel_visible = !panel_visible
			panel_cooldown = true
			panel_timer.start()
			

func _on_panel_timer_timeout() -> void:
	panel_cooldown = false

func _on_button_pressed(num: int) -> void:
	panel_cooldown = false
	panel_visible = !panel_visible
	panel.global_position = Vector2(-308,325)
	Global.curr_question = curr_candidate.response[num]
	_init_dialogue()
	minutes_bar.value -= 10
	

func _init_dialogue() -> void:
	panel.global_position = Vector2(-308,325)
	DialogueManager.show_dialogue_balloon(dialogue_resource, "answer")
	await DialogueManager.dialogue_ended
	if minutes_bar.value == 0:
		tablet.show()
		tablet_visible = true
		guess_time.emit()


func _on_tablet_gui_input(event: InputEvent) -> void:
	if !tablet_visible:
		if event is InputEventMouseButton:
			tablet.show()
			tablet_visible = !tablet_visible

func tablet_visibility_toggle() -> void:
	tablet_visible = false
