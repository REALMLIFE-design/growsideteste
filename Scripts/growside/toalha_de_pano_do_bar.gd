class_name ToalhaDePanoDoBar
extends RefCounted

## Fatia 1953: a toalha de pano do bar enxugava o balcão entre as rodadas com o gesto de quem conhece cada mancha e o fregues que via a toalha de pano do bar sabia que o balcão era limpo de verdade e cada visita rendia prata

const PRECO_toalhapano := 4708
const GORJETA_toalhapano := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_toalhapano)
	comprada = true

static func gorjeta_toalhapano() -> int:
	return GORJETA_toalhapano if comprada else 0
