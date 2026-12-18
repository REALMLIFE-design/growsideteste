class_name AparelhoDeVaporDoBar
extends RefCounted

## Fatia 1363: o aparelho de vapor na cozinha do bar morno mantinha o pastel da noite crocante e a visita que esperava a rodada com o vapor no nariz não segurava a fome e cada visita rendia prata

const PRECO_VAPOR := 2938
const GORJETA_VAPOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VAPOR)
	comprada = true

static func gorjeta_vapor() -> int:
	return GORJETA_VAPOR if comprada else 0
