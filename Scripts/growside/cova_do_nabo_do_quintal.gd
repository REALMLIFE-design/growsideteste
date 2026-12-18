class_name CovaDoNaboDoQuintal
extends RefCounted

## Fatia 3136: a cova do nabo do quintal empurrou a raça branca na terra fofa do canteiro da chuva e a visita que puxou o nabo da cova levou o caldo claro da sopa da noite e cada visita rendia prata

const PRECO_COVANABO := 8257
const GORJETA_COVANABO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVANABO)
	comprada = true

static func gorjeta_covanabo() -> int:
	return GORJETA_COVANABO if comprada else 0
