extends Node

@export var enabled: bool = true

func _ready() -> void:
	var dialogue: DialogueActionable2D = get_node("DialogueActionable2D")
	dialogue.monitoring = enabled
	
