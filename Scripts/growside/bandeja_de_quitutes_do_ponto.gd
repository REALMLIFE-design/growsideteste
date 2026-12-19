class_name BandejaDeQuitutesDoPonto
extends RefCounted

## Fatia 1382: a bandeja de quitutes no balcão do ponto girava com o bolo de rolo da tarde e a visita que provava cada quitute jurava que era herança de avó e cada visita rendia prata

const PRECO_QUITUTES := 2995
const GORJETA_QUITUTES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUITUTES)
	comprada = true

static func gorjeta_quitutes() -> int:
	return GORJETA_QUITUTES if comprada else 0
