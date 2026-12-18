class_name BancoDePraçaDaEsquina
extends RefCounted

## Fatia 1439: o banco de praça na esquina era o parlamento da vila e a visita que sentava no banco resolvia o mundo antes do sol se pôr e cada visita rendia prata

const PRECO_bancopraca := 3166
const GORJETA_bancopraca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bancopraca)
	comprada = true

static func gorjeta_bancopraca() -> int:
	return GORJETA_bancopraca if comprada else 0
