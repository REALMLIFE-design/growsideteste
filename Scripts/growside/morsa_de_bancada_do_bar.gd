class_name MorsaDeBancadaDoBar
extends RefCounted

## Fatia 2283: morsa de bancada que apertava o conserto do dia e cada visita rendia prata

const PRECO_MORSA := 5698
const GORJETA_MORSA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MORSA)
	comprada = true

static func gorjeta_morsa() -> int:
	return GORJETA_MORSA if comprada else 0
