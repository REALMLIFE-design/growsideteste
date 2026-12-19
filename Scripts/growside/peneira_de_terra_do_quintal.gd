class_name PeneiraDeTerraDoQuintal
extends RefCounted

## Fatia 3918: Peneira de Terra do Quintal, A peneira de terra do quintal preparava o solo das mudas..

const PRECO_TERRA := 9581
const GORJETA_TERRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERRA)
	comprada = true

static func gorjeta_terra() -> int:
	return GORJETA_TERRA if comprada else 0
