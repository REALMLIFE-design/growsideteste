class_name PosteDeLuzDaEsquina
extends RefCounted

## Fatia 1245: o poste de luz na esquina acendia a noite toda e a visita achava a esquina de longe e parava pra bater papo e cada visita rendia prata

const PRECO_POSTE := 2596
const GORJETA_POSTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POSTE)
	comprada = true

static func gorjeta_poste() -> int:
	return GORJETA_POSTE if comprada else 0
