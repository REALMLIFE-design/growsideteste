class_name JabuticabaDoQuintal
extends RefCounted

## Fatia 1681: a jabuticaba do quintal amadurecia no pé junto ao muro e a visita que colhia a jabuticaba do quintal levava a fruta da casa no bolso e cada visita rendia prata

const PRECO_jabuticaba := 3892
const GORJETA_jabuticaba := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_jabuticaba)
	comprada = true

static func gorjeta_jabuticaba() -> int:
	return GORJETA_jabuticaba if comprada else 0
