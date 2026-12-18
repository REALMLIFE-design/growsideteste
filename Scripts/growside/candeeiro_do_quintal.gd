class_name CandeeiroDoQuintal
extends RefCounted

## Fatia 2386: Candeeiro aceso no quintal a noite e cada visita rendia prata

const PRECO_candeeiro := 6007
const GORJETA_candeeiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_candeeiro)
	comprada = true

static func gorjeta_candeeiro() -> int:
	return GORJETA_candeeiro if comprada else 0
