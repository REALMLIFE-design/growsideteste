class_name EnvelopeDeRecadoDoPonto
extends RefCounted

## Fatia 2097: o envelope de recado do ponto guardou o recado da vizinha com a cola seca de sempre e a visita que entregou o envelope de recado do ponto e cada visita rendia prata

const PRECO_ENVRECARDO := 5140
const GORJETA_ENVRECARDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ENVRECARDO)
	comprada = true

static func gorjeta_envrecado() -> int:
	return GORJETA_ENVRECARDO if comprada else 0
