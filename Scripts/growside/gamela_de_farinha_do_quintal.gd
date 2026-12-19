class_name GamelaDeFarinhaDoQuintal
extends RefCounted

## Fatia 2006: a gamela de farinha do quintal recebeu a colheita da mandioca com o perfume da casa de farinha e a visita que mexeu na gamela de farinha do quintal sentiu a farinha fresca do dia e cada visita rendia prata

const PRECO_GAMELAFARINHA := 4867
const GORJETA_GAMELAFARINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAMELAFARINHA)
	comprada = true

static func gorjeta_gamelafarinha() -> int:
	return GORJETA_GAMELAFARINHA if comprada else 0
