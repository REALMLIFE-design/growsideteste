class_name CabacaDaAdega
extends RefCounted

## Fatia 1990: a cabaca da adega servia o caldo da feijoada com a concha de madeira e o fregues que repetiu a cabaca da adega limpou o prato com o pedaço do pão e cada visita rendia prata

const PRECO_CABACA := 4819
const GORJETA_CABACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CABACA)
	comprada = true

static func gorjeta_cabaca() -> int:
	return GORJETA_CABACA if comprada else 0
