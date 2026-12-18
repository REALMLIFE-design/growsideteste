class_name LenhaDoQuintal
extends RefCounted

## Fatia 1736: a lenha do quintal esquentava a água do banho no fogão a lenha do fundo e a visita que sentia a lenha do quintal arder ficava pra o jantar e cada visita rendia prata

const PRECO_lenha := 4057
const GORJETA_lenha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_lenha)
	comprada = true

static func gorjeta_lenha() -> int:
	return GORJETA_lenha if comprada else 0
