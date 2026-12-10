extends Node

@onready var npc = $"../JovemLenhador"

func _ready():
	if Flags.salvou_neto_caverna:
		npc.queue_free()
	
