class_name OrganizadorDeCabosDoBar
extends RefCounted

## Fatia 3852: Organizador de Cabos do Bar, O organizador de cabos do bar mantinha os equipamentos em ordem..

const PRECO_CABOS := 9515
const GORJETA_CABOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CABOS)
	comprada = true

static func gorjeta_cabos() -> int:
	return GORJETA_CABOS if comprada else 0
