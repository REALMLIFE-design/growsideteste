class_name SuqueiraDaAdega
extends RefCounted

## Fatia 1435: a suqueira de vidro na mesa da adega guardava o suco do dia e a visita que servia o copo viu a polpa assentar e pedia outra rodada de pão e cada visita rendia prata

const PRECO_suqueira := 3154
const GORJETA_suqueira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_suqueira)
	comprada = true

static func gorjeta_suqueira() -> int:
	return GORJETA_suqueira if comprada else 0
