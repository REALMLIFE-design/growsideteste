class_name PrateleiraDeCoposDaAdega
extends RefCounted

## Fatia 2200: a prateleira de copos da adega alinhava o brilho da casa e cada visita rendia prata

const PRECO_PRATCOPOS := 5449
const GORJETA_PRATCOPOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATCOPOS)
	comprada = true

static func gorjeta_pratcopos() -> int:
	return GORJETA_PRATCOPOS if comprada else 0
