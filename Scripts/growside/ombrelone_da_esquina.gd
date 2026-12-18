class_name OmbreloneDaEsquina
extends RefCounted

## Fatia 2219: o ombrelone da esquina abriu a sombra do vendedor e cada visita rendia prata

const PRECO_OMBRELONE := 5506
const GORJETA_OMBRELONE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OMBRELONE)
	comprada = true

static func gorjeta_ombrelone() -> int:
	return GORJETA_OMBRELONE if comprada else 0
