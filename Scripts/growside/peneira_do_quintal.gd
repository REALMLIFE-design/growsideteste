class_name PeneiraDoQuintal
extends RefCounted

## Fatia 2406: Peneira de bambu pendurada no quintal e cada visita rendia prata

const PRECO_peneira := 6067
const GORJETA_peneira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_peneira)
	comprada = true

static func gorjeta_peneira() -> int:
	return GORJETA_peneira if comprada else 0
