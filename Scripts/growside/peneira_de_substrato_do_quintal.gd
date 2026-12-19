class_name PeneiraDeSubstratoDoQuintal
extends RefCounted

## Fatia 3898: Peneira de Substrato do Quintal, A peneira de substrato do quintal preparava o solo das mudas..

const PRECO_SUBSTRATO := 9561
const GORJETA_SUBSTRATO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SUBSTRATO)
	comprada = true

static func gorjeta_substrato() -> int:
	return GORJETA_SUBSTRATO if comprada else 0
