class_name CinzeiroDeBarroDoBar
extends RefCounted

## Fatia 2158: o cinzeiro de barro do bar recolhia a bituca da mesa no barro de sempre e cada visita rendia prata

const PRECO_CINZBARRO := 5323
const GORJETA_CINZBARRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINZBARRO)
	comprada = true

static func gorjeta_cinzbarro() -> int:
	return GORJETA_CINZBARRO if comprada else 0
