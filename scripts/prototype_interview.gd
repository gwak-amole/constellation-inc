extends Control
signal guess_time

@export var spawner: Node
@export var clipboard: TextureButton
@export var panel: Panel
@export var panel_timer: Timer
@export var dialogue_choices: VBoxContainer

@export var tablet: Control
@export var tablet_button: TextureButton

@export var guess_tablet: Control

@export var heart_container: HBoxContainer

@export var minutes_bar: ProgressBar

var dialogue_resource = load("res://dialogue/prototype_dialogue.dialogue")

var curr_candidate
var curr_candi

var candidates: Array[CandidateProfile]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.correct = 0
	Global.first_time = false
	$AudioStreamPlayer.play()
	candidates = spawner.candidates
	tablet.connect("closed", tablet_visibility_toggle)
	guess_tablet.connect("result",next_person_or_game_over)
	tablet.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.hide()
	tablet.hide()
	
	new_person()
	
	for heart in heart_container.get_children():
		heart.hide()
	
func new_person() -> void:
	if curr_candi:
		remove_child(curr_candi)
	if curr_candidate:
		candidates.erase(curr_candidate)
	curr_candidate = spawner.candidates.pick_random()
	curr_candi = curr_candidate.scene.instantiate()
	add_child(curr_candi)
	Global.curr_candidate = curr_candidate.name
	Global.curr_star = curr_candidate.star_sign
	curr_candi.show()
	curr_candi.global_position = Vector2(170,50)

func reset_time() -> void:
	minutes_bar.value = 30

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
		print("it's time for guessing!")
		guess_tablet.process_mode = Node.PROCESS_MODE_ALWAYS
		get_tree().paused = true
		guess_tablet.show()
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
	
func next_person_or_game_over(result: bool) -> void:
	guess_tablet.hide()
	tablet_button.show()
	get_tree().paused = false
	if result:
		print("so global correct is up now")
		Global.correct += 1
		print(Global.correct)
		for i in range(Global.correct):
			heart_container.get_child(i).show()
	else:
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
	if Global.correct == 3:
		get_tree().change_scene_to_file("res://scenes/victory.tscn")
	else:
		new_person()
		reset_time()
