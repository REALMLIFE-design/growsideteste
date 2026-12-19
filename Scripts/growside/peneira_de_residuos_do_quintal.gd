class_name PeneiraDeResiduosDoQuintal
extends RefCounted

## Fatia 3988: Peneira de Residuos do Quintal, A peneira de residuos do quintal preparava o solo das mudas..

const PRECO_RESIDUOS := 9651
const GORJETA_RESIDUOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RESIDUOS)
	comprada = true

static func gorjeta_residuos() -> int:
	return GORJETA_RESIDUOS if comprada else 0
