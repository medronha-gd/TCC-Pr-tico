class_name InteractionPrompt extends MarginContainer

@onready var prompt_text: RichTextLabel = %PromptText


func _ready() -> void:
	_init_prompt_text()
	_fade_in()


func _init_prompt_text() -> void:
	prompt_text.bbcode_enabled = true
	prompt_text.text = "[wave][E][/wave]"


func _fade_in() -> void:
	var tween: Tween = get_tree().create_tween()
	
	tween.tween_property(prompt_text, "modulate:a", 1.0, 1.5).from(0.0)
	tween.set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_SINE)
	
	await tween.finished
	tween.kill()


func _fade_out() -> void:
	var tween: Tween = get_tree().create_tween()
	
	tween.tween_property(prompt_text, "modulate:a", 0.0, 1.5).from(0.0)
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_SINE)

	await tween.finished
	tween.kill()
