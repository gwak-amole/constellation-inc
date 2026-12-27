class_name CandidateProfile
extends Resource

@export var name: String
@export var scene: PackedScene
@export_enum("Capricorn", "Aquarius", "Pisces", "Aries", "Taurus", "Gemini", "Cancer", "Leo", "Virgo", "Libra", "Scorpio", "Sagittarius") var star_sign: String
@export var response: Dictionary = {
	1: "yes",
	2: "no",
	3: "I don't wanna",
	4: "yes of course girllll",
	5: "nawr",
	6: "noasdf",
}


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
