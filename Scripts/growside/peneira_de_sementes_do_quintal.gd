class_name PeneiraDeSementesDoQuintal
extends RefCounted

## Fatia 3968: Peneira de Sementes do Quintal, A peneira de sementes do quintal preparava o solo das mudas..

const PRECO_SEMENTES := 9631
const GORJETA_SEMENTES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SEMENTES)
	comprada = true

static func gorjeta_sementes() -> int:
	return GORJETA_SEMENTES if comprada else 0
