class_name MesaDeCabeceiraDoPonto
extends RefCounted

## Fatia 2672: a mesa de cabeceira do ponto ao lado do cadeirao, onde o dono anotava as corridas do dia

const PRECO_MESACAB := 6865
const GORJETA_MESACAB := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MESACAB)
	comprada = true

static func gorjeta_mesacab() -> int:
	return GORJETA_MESACAB if comprada else 0
