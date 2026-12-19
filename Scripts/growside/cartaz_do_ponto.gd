class_name CartazDoPonto
extends RefCounted

## Fatia 1842: o cartaz do ponto anunciava a liquidação com letra de pincel no papel pardo e a visita que lia o cartaz do ponto chegava antes da fila e cada visita rendia prata

const PRECO_cartaz := 4375
const GORJETA_cartaz := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cartaz)
	comprada = true

static func gorjeta_cartaz() -> int:
	return GORJETA_cartaz if comprada else 0
