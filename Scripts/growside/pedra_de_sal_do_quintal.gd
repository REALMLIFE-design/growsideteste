class_name PedraDeSalDoQuintal
extends RefCounted

## Fatia 2116: a pedra de sal do quintal amansou o bicho do terreiro com o bloco roído de sempre e a visita que lamberiu a pedra de sal do quintal e cada visita rendia prata

const PRECO_PEDRASAL := 5197
const GORJETA_PEDRASAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEDRASAL)
	comprada = true

static func gorjeta_pedrasal() -> int:
	return GORJETA_PEDRASAL if comprada else 0
