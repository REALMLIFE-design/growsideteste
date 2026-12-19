class_name SucoDaFarinhaDoBar
extends RefCounted

## Fatia 1848: o suco da farinha do bar misturava a fruta na hora no liquidificador velho e o fregues que pedia o suco da farinha do bar tomava dois copos sem pensar e cada visita rendia prata

const PRECO_sucofarinha := 4393
const GORJETA_sucofarinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sucofarinha)
	comprada = true

static func gorjeta_sucofarinha() -> int:
	return GORJETA_sucofarinha if comprada else 0
