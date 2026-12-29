extends Node
## Celular System - Sistema de celular no jogo.
##
## O jogador pode usar o celular para:
## - Abrir agenda de contatos
## - Ver mensagens
## - Acessar internet/radio
## - Chamar táxi
## - Acessar banco/financeiro
## - Jogar jogos simples

@export var telefone_modelo: String = "res://Models/telefone.glb"
@export var icon_in_hud: String = "res://Icons/telefone.png"

var _player: Node3D
var _calling: bool = false
var _current_contact: String = ""

func _ready() -> void:
	_player = get_tree().get_first_node_in_group("Player")
	if _player == null:
		push_warning("CelularSystem: Player não encontrado")

func abrir_agenda() -> void:
	push_warning("Celular: Abrir agenda de contatos")
	# TODO: Implementar agenda visual

func fazer_ligacao(contact_name: String) -> void:
	_current_contact = contact_name
	_callling = true
	push_warning("Celular: Ligando para " + contact_name)
	# TODO: Implementar sistema de ligação

func desligar() -> void:
	_callling = false
	_current_contact = ""
	push_warning("Celular: Ligação encerrada")

func chamar_taxi() -> void:
	# Solicita taxi para ir à posição atual do jogador
	var taxi := get_node_or_null("/root/TaxiSystem")
	if taxi:
		taxi.chamar_taxi(_player.global_position)
	else:
		push_warning("Celular: Taxi system nao encontrado, tentando iniciar...")
		# Auto-inicializar se necessário

func verificar_mensagens() -> void:
	push_warning("Celular: Verificar mensagens")
	# TODO: Implementar sistema de mensagens

func abrir_radio() -> void:
	push_warning("Celular: Abrir rádio")
	# TODO: Implementar estações de rádio

func comprar_combustivel(quantia: int) -> bool:
	if _player and _player.has_method("add_money"):
		# Simula compra de combustível
		_player.add_money(-quantia)
		push_warning("Celular: Comprado $" + str(quantia) + " em combustível")
		return true
	return false