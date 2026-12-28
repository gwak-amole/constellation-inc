extends Control
signal closed

@export var text_panel: Panel
@export var image: TextureRect
@export var vbox: VBoxContainer
@export var back_button: Button


var hints = {
	"Aries": "Direct, Pioneer, Energetic",
	"Taurus": "Perservering, Stubborn, Dependable",
	"Gemini": "Talkative, Flexible/Adaptable, Expressive",
	"Cancer": "Nurturing, Sensitive, Protective",
	"Leo": "Ruler, Authoritative, Caring",
	"Virgo": "Analytical, Reserved, Observant",
	"Libra": "Fair, Diplomatic, Indecisive",
	"Scorpio": "Perceptive, Resourceful, Possessive",
	"Sagittarius": "Adventurous, Independent, Optimistic",
	"Capricorn": "Loner, Ambitious, Disciplined",
	"Aquarius": "Independent thinker, Detached, Intellectual",
	"Pisces": "Compassionate, Dreamy, Emotionally expressive"
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text_panel.hide()
	image.hide()
	back_button.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_star_pressed(sign: String) -> void:
	var file_name = str("res://assets/utilities/" + sign + ".png")
	var texture_file = load(file_name)
	image.texture = texture_file
	image.show()
	text_panel.show()
	text_panel.get_child(0).text = sign
	text_panel.get_child(1).text = hints[sign]
	back_button.show()
	_hide_all_buttons()
	
func _hide_all_buttons() -> void:
	for hbox in vbox.get_children():
		for button in hbox.get_children():
			button.hide()

func _show_all_buttons() -> void:
	for hbox in vbox.get_children():
		for button in hbox.get_children():
			button.show()


func _on_back_pressed() -> void:
	_show_all_buttons()
	image.hide()
	text_panel.hide()
	back_button.hide()


func _on_xbutton_pressed() -> void:
	hide()
	closed.emit()
