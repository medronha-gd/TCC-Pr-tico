
extends Node

var estado_mundo: int = 1
var porta_origem: String = ""
var chuva: int = 1
func addchuva():
	chuva = chuva+1
	if chuva > 40:
		estado_mundo = 3
	elif chuva > 20:
		estado_mundo = 2
	else:
		estado_mundo = 1

func posicionar_personagem(identificador: String):
	var pontos = get_tree().get_nodes_in_group("Retornos")
	var jogadores = get_tree().get_nodes_in_group("Player")

	if jogadores.is_empty():
		push_error("Personagem não encontrado no grupo Player.")
		return

	for ponto in pontos:
		if ponto.identificador == identificador:
			jogadores[0].global_position = ponto.global_position
			return

	push_error("Marcador não encontrado: " + identificador)


func entrar_na_casa(caminho_casa: String, identificador: String):
	porta_origem = identificador

	var erro = get_tree().change_scene_to_file(caminho_casa)

	if erro == OK:
		await get_tree().scene_changed
		posicionar_personagem(porta_origem)
	else:
		push_error("Não foi possível carregar a casa: " + caminho_casa)


func sair_da_casa():
	var caminho_mapa = ""

	match estado_mundo:
		1:
			caminho_mapa = "res://levels/tete 2/vila1.tscn"
		2:
			caminho_mapa = "res://levels/tete 2/vila2.tscn"
		3:
			caminho_mapa = "res://levels/tete 2/vila3.tscn"

	if caminho_mapa == "":
		push_error("Estado do mundo inválido.")
		return

	var erro = get_tree().change_scene_to_file(caminho_mapa)

	if erro == OK:
		await get_tree().scene_changed
		posicionar_personagem(porta_origem)
	else:
		push_error("Não foi possível carregar o mapa: " + caminho_mapa)
