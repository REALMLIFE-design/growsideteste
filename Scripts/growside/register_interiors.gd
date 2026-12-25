extends Node
## RegisterInteriors - Registra todos os interiores do jogo no LazyAreaLoader.
##
## Este script registra todos os interiores existentes em scenes/interiors/
## para carregamento preguiçoso (on-demand). Quando o jogador se aproximar
## de um desses locais, o interior será instanciado automaticamente.

func push_debug(msg: String) -> void:
	print(msg)

func _ready() -> void:
	# Registra todos os interiores do jogo
	_registrar_todos_interiores()
	push_debug("RegisterInteriors: interiores registrados para carregamento sob demanda.")

func _registrar_todos_interiores() -> void:
	var interiors := [
		# [area_id, cena_caminho, posicao, raio]
		["banco", "res://scenes/interiors/BancoInterior.tscn", Vector3(1500, 0, 2000), 30.0],
		["bar", "res://scenes/interiors/BarInterior.tscn", Vector3(500, 0, 1500), 30.0],
		["casa", "res://scenes/interiors/CasaInterior.tscn", Vector3(200, 0, 500), 30.0],
		["delegacia", "res://scenes/interiors/DelegaciaInterior.tscn", Vector3(2000, 0, 1000), 30.0],
		["garagem", "res://scenes/interiors/GaragemInterior.tscn", Vector3(1200, 0, 1800), 30.0],
		["loja", "res://scenes/interiors/LojaInterior.tscn", Vector3(800, 0, 1200), 30.0],
		["mercado", "res://scenes/interiors/MercadoInterior.tscn", Vector3(1000, 0, 1800), 30.0],
		["oficina", "res://scenes/interiors/OficinaInterior.tscn", Vector3(1200, 0, 1600), 30.0],
		["posto", "res://scenes/interiors/PostoInterior.tscn", Vector3(600, 0, 1400), 30.0],
		["predio", "res://scenes/interiors/PredioInterior.tscn", Vector3(1800, 0, 500), 30.0],
	]
	
	var la := get_node_or_null("/root/LazyAreaLoader")
	if la == null:
		push_error("RegisterInteriors: LazyAreaLoader nao encontrado como autoload!")
		return
	
	for interior in interiors:
		var area_id: String = interior[0]
		var cena_caminho: String = interior[1]
		var posicao: Vector3 = interior[2]
		var raio: float = interior[3]
		la.registrar_area(area_id, cena_caminho, posicao, raio)
		push_debug("LazyAreaLoader: Interior registrado - " + area_id + " em " + str(posicao))
