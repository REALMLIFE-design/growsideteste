class_name PipaAmarradaNoQuintal
extends RefCounted

## Fatia 2076: a pipa amarrada no quintal bailou no céu da tarde com a rabiola trançada de sempre e a visita que soltou os olhos na pipa amarrada no quintal e cada visita rendia prata

const PRECO_PIPAQUINTAL := 5077
const GORJETA_PIPAQUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIPAQUINTAL)
	comprada = true

static func gorjeta_pipaquintal() -> int:
	return GORJETA_PIPAQUINTAL if comprada else 0
