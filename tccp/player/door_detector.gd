extends Area2D
## Usado para mostar o texto de prompt
@export var interaction_prompt: InteractionPrompt


func _ready() -> void:
	self.area_entered.connect(_on_area_entered)
	self.area_exited.connect(_on_area_exited)


func _on_area_entered(area: Area2D) -> void:
	if interaction_prompt == null:
		return
		
	if area.is_in_group("Portas"):
		interaction_prompt.set_text_visibility(true)


func _on_area_exited(area: Area2D) -> void:
	if interaction_prompt == null:
		return
	
	if area.is_in_group("Portas"):
		interaction_prompt.set_text_visibility(false)
