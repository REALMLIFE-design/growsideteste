class_name CartazDeFestaDoPonto
extends RefCounted

## Fatia 2077: o cartaz de festa do ponto anunciou o domingo com a letra de giz de sempre e a visita que parou pra ler o cartaz de festa do ponto e cada visita rendia prata

const PRECO_CARTFESTA := 5080
const GORJETA_CARTFESTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARTFESTA)
	comprada = true

static func gorjeta_cartfesta() -> int:
	return GORJETA_CARTFESTA if comprada else 0
