class_name TrocoDaVanDoPonto
extends RefCounted

## Fatia 2942: o troco da van do ponto contado moedinha por moedinha na lata do cobrador era conta que nunca errava e a visita que conferiu o troco da van saiu com a fé do dia em dia e cada visita rendia prata

const PRECO_TROCOVAN := 7675
const GORJETA_TROCOVAN := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TROCOVAN)
	comprada = true

static func gorjeta_trocovan() -> int:
	return GORJETA_TROCOVAN if comprada else 0
