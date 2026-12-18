class_name SuporteDeMangueiraDoQuintal
extends RefCounted

## Fatia 1391: o suporte de pneu velho enrolava a mangueira do quintal sem nó e a visita que ajudava a regar nunca mais enrolou mangueira errada na vida e cada visita rendia prata

const PRECO_MANGUEIRA := 3022
const GORJETA_MANGUEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANGUEIRA)
	comprada = true

static func gorjeta_mangueira() -> int:
	return GORJETA_MANGUEIRA if comprada else 0
