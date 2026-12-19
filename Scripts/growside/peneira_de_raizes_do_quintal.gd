class_name PeneiraDeRaizesDoQuintal
extends RefCounted

## Fatia 3948: Peneira de Raizes do Quintal, A peneira de raizes do quintal preparava o solo das mudas..

const PRECO_RAIZES := 9611
const GORJETA_RAIZES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RAIZES)
	comprada = true

static func gorjeta_raizes() -> int:
	return GORJETA_RAIZES if comprada else 0
