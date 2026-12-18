class_name PortaBicicletaDaEsquina
extends RefCounted

## Fatia 1389: o porta-bicicleta de ferro na calçada da esquina segurava a magrela da vila e a visita que chegava de bicicleta entrava direto na conversa sem se preocupar e cada visita rendia prata

const PRECO_PORTABICI := 3016
const GORJETA_PORTABICI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTABICI)
	comprada = true

static func gorjeta_portabici() -> int:
	return GORJETA_PORTABICI if comprada else 0
