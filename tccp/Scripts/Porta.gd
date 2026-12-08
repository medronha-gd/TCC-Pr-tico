
extends Node2D

@export var identificador: String
@export_file("*.tscn") var cena_destino: String
@export_enum("Entrar", "Sair") var tipo_porta: String = "Entrar"

var jogador_perto: bool = false


func _ready():
	$Area2D.body_entered.connect(_on_body_entered)
	$Area2D.body_exited.connect(_on_body_exited)


func _process(_delta):
	if jogador_perto and Input.is_action_just_pressed("interact"):
		interagir()


func _on_body_entered(body):
	if body.is_in_group("Player"):
		print("entrou")
		jogador_perto = true


func _on_body_exited(body):
	if body.is_in_group("Player"):
		jogador_perto = false


func interagir():
	if tipo_porta == "Entrar":
		if cena_destino.is_empty():
			return

		Global.entrar_na_casa(cena_destino, identificador)

	elif tipo_porta == "Sair":
		Global.porta_origem = identificador
		Global.sair_da_casa()
