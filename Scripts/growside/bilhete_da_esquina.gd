class_name BilheteDaEsquina
extends RefCounted

## Fatia 2274: bilhete da esquina que valia aposta e promessa e cada visita rendia prata

const PRECO_BILHETE := 5671
const GORJETA_BILHETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BILHETE)
	comprada = true

static func gorjeta_bilhete() -> int:
	return GORJETA_BILHETE if comprada else 0
