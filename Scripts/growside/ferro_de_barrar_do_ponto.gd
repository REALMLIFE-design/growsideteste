class_name FerroDeBarrarDoPonto
extends RefCounted

## Fatia 1337: a prancha de barrar na cozinha do ponto alisava a massa do bolo da tarde e a visita que provava a massa crua pedia o pedaço assado antes e cada visita rendia prata

const PRECO_PONTO := 2860
const GORJETA_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PONTO)
	comprada = true

static func gorjeta_barrar() -> int:
	return GORJETA_PONTO if comprada else 0
