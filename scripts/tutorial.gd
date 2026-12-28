extends Control

@export var anim: AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ColorRect.hide()
	$AudioStreamPlayer.play()
	Global.tutorial_cont.connect(tutorial_next)
	Global.tutorial_done.connect(tutorial_over)
	Global.tutorial_start()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func tutorial_next(num: int):
	anim.play("step_" + str(num))

func tutorial_over():
	$ColorRect.show()
	$AnimationPlayer2.play("fade_out")
	await $AnimationPlayer2.animation_finished
	get_tree().change_scene_to_file("res://scenes/prototype_interview.tscn")
