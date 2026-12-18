class_name PratoDoDiaDoBar
extends RefCounted

## Fatia 2833: o prato do dia do bar saia da cozinha com o cheiro de meio dia em ponto e a visita que pedia o prato do dia levava a sobremesa do cozinheiro de brinde e cada visita rendia prata

const PRECO_PRATODIA := 7348
const GORJETA_PRATODIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATODIA)
	comprada = true

static func gorjeta_pratodia() -> int:
	return GORJETA_PRATODIA if comprada else 0
