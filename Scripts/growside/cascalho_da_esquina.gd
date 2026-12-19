class_name CascalhoDaEsquina
extends RefCounted

## Fatia 1999: o cascalho da esquina rangeu no degrau da ladeira com o farfalhar da bota e a molecada que brincou no cascalho da esquina juntou a pedrinha lisa da sorte e cada visita rendia prata

const PRECO_CASCALHO := 4846
const GORJETA_CASCALHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASCALHO)
	comprada = true

static func gorjeta_cascalho() -> int:
	return GORJETA_CASCALHO if comprada else 0
