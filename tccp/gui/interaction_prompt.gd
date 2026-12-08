class_name InteractionPrompt extends MarginContainer

@onready var prompt_text: RichTextLabel = %PromptText

@export_category("Tween Variables")
@export var tween_speed: float = 0.5
var transparent: Color = Color(0.0, 0.0, 0.0, 0.0)
var white: Color = Color(1.0, 1.0, 1.0, 1.0)


func _ready() -> void:
	_init_prompt_text()


func _init_prompt_text() -> void:
	prompt_text.bbcode_enabled = true
	prompt_text.text = "[wave][E][/wave]" # Efeito de texto
	
	prompt_text.modulate = Color.TRANSPARENT # Apenas a cor é animada


func set_text_visibility(is_shown: bool) -> void:
	if is_shown == true:
		_animate_fade_in()
	else:
		_animate_fade_out()


func _animate_fade_in() -> void:
	var tween: Tween = get_tree().create_tween()
	
	tween.tween_property(prompt_text, "modulate", white, tween_speed).from(transparent)
	tween.set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_SINE)
	
	await tween.finished
	tween.kill()


func _animate_fade_out() -> void:
	var tween: Tween = get_tree().create_tween()
	
	tween.tween_property(prompt_text, "modulate", transparent, tween_speed).from(white)
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_SINE)

	await tween.finished
	tween.kill()
