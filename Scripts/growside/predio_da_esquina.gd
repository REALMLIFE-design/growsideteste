class_name PredioDaEsquina
extends RefCounted

## Fatia 2364: predio da esquina tinha o melhor punto e cada visita rendia prata

const PRECO_PREDIO := 5941
const GORJETA_PREDIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PREDIO)
	comprada = true

static func gorjeta_predio() -> int:
	return GORJETA_PREDIO if comprada else 0
