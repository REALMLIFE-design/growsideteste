class_name RadinhoDoPonto
extends RefCounted

## Fatia 2697: o radinho de pilha no ponto tocava o embalo da tarde e a visita que esperava o onibus ficava ouvindo o romantico ate o busao chegar e cada visita rendia prata

const PRECO_RADINHO := 6940
const GORJETA_RADINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADINHO)
	comprada = true

static func gorjeta_radinho() -> int:
	return GORJETA_RADINHO if comprada else 0
