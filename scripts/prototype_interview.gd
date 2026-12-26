extends Control

@export var spawner: Node
@export var panel: Panel
@export var panel_timer: Timer
@export var dialogue_choices: VBoxContainer

var dialogue_resource = load("res://dialogue/prototype_dialogue.dialogue")

var curr_candidate
var curr_candi

var panel_visible = false
var panel_cooldown = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	curr_candidate = spawner.candidates.pick_random()
	curr_candi = curr_candidate.scene.instantiate()
	add_child(curr_candi)
	Global.curr_candidate = curr_candidate.name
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

func _on_button_pressed() -> void:
	panel_cooldown = false
	panel_visible = !panel_visible
	panel.global_position = Vector2(-308,325)
	Global.curr_question = curr_candidate.response[1]
	_init_dialogue()

func _on_button_2_pressed() -> void:
	panel_cooldown = false
	panel_visible = !panel_visible
	panel.global_position = Vector2(-308,325)
	Global.curr_question = curr_candidate.response[2]
	_init_dialogue()

func _on_button_3_pressed() -> void:
	panel_cooldown = false
	panel_visible = !panel_visible
	panel.global_position = Vector2(-308,325)
	Global.curr_question = curr_candidate.response[3]
	_init_dialogue()

func _on_button_4_pressed() -> void:
	panel_cooldown = false
	panel_visible = !panel_visible
	panel.global_position = Vector2(-308,325)
	Global.curr_question = curr_candidate.response[4]
	_init_dialogue()

func _on_button_5_pressed() -> void:
	panel_cooldown = false
	panel_visible = !panel_visible
	panel.global_position = Vector2(-308,325)
	Global.curr_question = curr_candidate.response[5]
	_init_dialogue()

func _on_button_6_pressed() -> void:
	panel_cooldown = false
	panel_visible = !panel_visible
	panel.global_position = Vector2(-308,325)
	Global.curr_question = curr_candidate.response[6]
	_init_dialogue()

func _init_dialogue() -> void:
	panel.global_position = Vector2(-308,325)
	DialogueManager.show_dialogue_balloon(dialogue_resource, "answer")
