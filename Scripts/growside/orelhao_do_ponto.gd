class_name OrelhaoDoPonto
extends RefCounted

## Fatia 1252: o orelhao na esquina do ponto tocava na hora do pao e a visita parava pra ligar pra familia e contava do cheiro da vila e cada visita rendia prata

const PRECO_ORELHAO := 2617
const GORJETA_ORELHAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ORELHAO)
	comprada = true

static func gorjeta_orelhao() -> int:
	return GORJETA_ORELHAO if comprada else 0
