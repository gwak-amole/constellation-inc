extends Node

signal tutorial_cont(number:int)
signal tutorial_done

var curr_question: String
var curr_candidate: String
var curr_star: String

var correct = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func tutorial_next(number: int):
	tutorial_cont.emit(number)
	
func tutorial_start():
	var resource = load("res://dialogue/tutorial.dialogue")
	DialogueManager.show_dialogue_balloon(resource, "start")
	await DialogueManager.dialogue_ended
	tutorial_next(1)
	await get_tree().create_timer(1.0).timeout
	tutorial_done.emit()
