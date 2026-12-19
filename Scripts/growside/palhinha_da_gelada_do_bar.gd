class_name PalhinhaDaGeladaDoBar
extends RefCounted

## Fatia 2898: a palhinha da gelada do bar vinha na caixinha colorida do balcao e a visita que soprou a palhinha da gelada fez bolha no copo e cada visita rendia prata

const PRECO_PALHINHAGELADA := 7543
const GORJETA_PALHINHAGELADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALHINHAGELADA)
	comprada = true

static func gorjeta_palhinhagelada() -> int:
	return GORJETA_PALHINHAGELADA if comprada else 0
