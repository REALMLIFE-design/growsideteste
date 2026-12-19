class_name PapelDaMangaDaEsquina
extends RefCounted

## Fatia 3034: o papel da manga da esquina de jornal velho embrulhava a duzia da banca e a visita que abriu o papel da manga cheirou a fruta antes de pagar e cada visita rendia prata

const PRECO_PAPELMANGA := 7951
const GORJETA_PAPELMANGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAPELMANGA)
	comprada = true

static func gorjeta_papelmanga() -> int:
	return GORJETA_PAPELMANGA if comprada else 0
