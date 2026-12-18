class_name JabutiDoQuintal
extends RefCounted

## Fatia 1816: o jabuti do quintal atravessava o terreiro no seu passo devagar e a visita que achava o jabuti do quintal fazia questão de batizar ele e cada visita rendia prata

const PRECO_jabuti := 4297
const GORJETA_jabuti := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_jabuti)
	comprada = true

static func gorjeta_jabuti() -> int:
	return GORJETA_jabuti if comprada else 0
