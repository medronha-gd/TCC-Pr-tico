extends Node2D

@export var npc_scene: PackedScene
@export var jovem_spawn: Marker2D

var new_jovem: Node2D

func _ready() -> void:
	if Flags.salvou_neto_caverna == true:
		_spawn_jovem_lenhador()
		_move_jovem_lenhador(new_jovem)

func _spawn_jovem_lenhador() -> void:
	new_jovem = npc_scene.instantiate()
	get_tree().root.add_child(new_jovem)


func _move_jovem_lenhador(jovem: Node2D) -> void:
	jovem.global_position = jovem_spawn.global_position
