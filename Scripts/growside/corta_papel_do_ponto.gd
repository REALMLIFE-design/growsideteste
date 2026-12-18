class_name CortaPapelDoPonto
extends RefCounted

## Fatia 1387: o corta-papel de madeira na gaveta do ponto preparava o embrulho do bolo da tarde e a visita que saia com o embrulho amarrado com barbante levava a vila inteira dentro do papel e cada visita rendia prata

const PRECO_CORTAPAPEL := 3010
const GORJETA_CORTAPAPEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTAPAPEL)
	comprada = true

static func gorjeta_cortapapel() -> int:
	return GORJETA_CORTAPAPEL if comprada else 0
