class_name CordaDeVaralDoQuintal
extends RefCounted

## Fatia 2331: corda de varal nova segurava tudo e cada visita rendia prata

const PRECO_CORDAVARAL := 5842
const GORJETA_CORDAVARAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDAVARAL)
	comprada = true

static func gorjeta_cordavaral() -> int:
	return GORJETA_CORDAVARAL if comprada else 0
