class_name CovaDoCacauDoQuintal
extends RefCounted

## Fatia 3271: cabozinho de cacau que o dono guarda pra plantar um dia

const PRECO_COVACACAU := 8662
const GORJETA_COVACACAU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACACAU)
	comprada = true

static func gorjeta_covacacau() -> int:
	return GORJETA_COVACACAU if comprada else 0
