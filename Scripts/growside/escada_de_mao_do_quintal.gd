class_name EscadaDeMaoDoQuintal
extends RefCounted

## Fatia 2306: escada de mao que subia na colheita e cada visita rendia prata

const PRECO_ESCADAMAO := 5767
const GORJETA_ESCADAMAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESCADAMAO)
	comprada = true

static func gorjeta_escadamao() -> int:
	return GORJETA_ESCADAMAO if comprada else 0
