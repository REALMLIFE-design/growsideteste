class_name RadioDePilhaDoPonto
extends RefCounted

## Fatia 2237: radio de pilha que tocava moda antiga no ponto e cada visita rendia prata

const PRECO_RADIOPILHA := 5560
const GORJETA_RADIOPILHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADIOPILHA)
	comprada = true

static func gorjeta_radiopilha() -> int:
	return GORJETA_RADIOPILHA if comprada else 0
