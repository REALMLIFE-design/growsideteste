class_name EsteiraDoBancoDoAdego
extends RefCounted

## Fatia 2980: a esteira do banco do adego de palha trançada forrava o banco da varanda e a visita que sentou na esteira do banco contou a vida inteira no alpendre e cada visita rendia prata

const PRECO_ESTEIRABANCO := 7789
const GORJETA_ESTEIRABANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTEIRABANCO)
	comprada = true

static func gorjeta_esteirabanco() -> int:
	return GORJETA_ESTEIRABANCO if comprada else 0
