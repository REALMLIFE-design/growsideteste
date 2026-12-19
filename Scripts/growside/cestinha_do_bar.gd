class_name CestinhaDoBar
extends RefCounted

## Fatia 2723: a cestinha do bar chegava com o petisco da casa e a visita que aceitava a cestinha já pedia a rodada de conversa e cada visita rendia prata

const PRECO_CESTINHA := 7018
const GORJETA_CESTINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTINHA)
	comprada = true

static func gorjeta_cestinha() -> int:
	return GORJETA_CESTINHA if comprada else 0
