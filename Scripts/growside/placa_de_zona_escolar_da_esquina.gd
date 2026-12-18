class_name PlacaDeZonaEscolarDaEsquina
extends RefCounted

## Fatia 2174: a placa de zona escolar da esquina avisava o motorista na esquina de sempre e cada visita rendia prata

const PRECO_PLACZONA := 5371
const GORJETA_PLACZONA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLACZONA)
	comprada = true

static func gorjeta_placzona() -> int:
	return GORJETA_PLACZONA if comprada else 0
