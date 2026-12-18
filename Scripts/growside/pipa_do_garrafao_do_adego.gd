class_name PipaDoGarrafaoDoAdego
extends RefCounted

## Fatia 3385: A pipa de tras do balcao do adego, reservatorio que alimenta o garrafa-o sem parar.

const PRECO_PIPAGARRAFAO := 9004
const GORJETA_PIPAGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIPAGARRAFAO)
	comprada = true

static func gorjeta_pipagarrafao() -> int:
	return GORJETA_PIPAGARRAFAO if comprada else 0
