extends Area2D

@export var interaction_prompt: InteractionPrompt

@onready var player: Player = self.owner

var can_talk: bool = true


func _init() -> void:
	DialogueManager.dialogue_started.connect(_on_dialog_started)
	DialogueManager.dialogue_ended.connect(_on_dialog_ended)


func _ready() -> void:
	self.area_entered.connect(_on_area_entered)
	self.area_exited.connect(_on_area_exited)


func _on_dialog_started(_resource: DialogueResource) -> void:
	Flags.can_move = false
	can_talk = false
	interaction_prompt.set_text_visibility(false)
	player.velocity = Vector2.ZERO


func _on_dialog_ended(_resource: DialogueResource) -> void:
	Flags.can_move = true
	can_talk = true
	interaction_prompt.set_text_visibility(true)


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		var areas: Array[Area2D] = self.get_overlapping_areas()
		for area in areas:
			if area is DialogueActionable2D and can_talk == true:
				area.action()
				break


func _on_area_entered(area: DialogueActionable2D) -> void:
	if interaction_prompt == null:
		push_error("Interaction prompt está nulo")
		return
		
	if area is DialogueActionable2D:
		interaction_prompt.set_text_visibility(true)


func _on_area_exited(area: DialogueActionable2D) -> void:
	if interaction_prompt == null:
		push_error("Interaction prompt está nulo")
		return
		
	if area is DialogueActionable2D:
		interaction_prompt.set_text_visibility(false)
