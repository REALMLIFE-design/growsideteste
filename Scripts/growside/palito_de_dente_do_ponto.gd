class_name PalitoDeDenteDoPonto
extends RefCounted

## Fatia 2147: o palito de dente do ponto ficava no potinho do balcão da banca de sempre e cada visita rendia prata

const PRECO_PALDENTE := 5290
const GORJETA_PALDENTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALDENTE)
	comprada = true

static func gorjeta_paldente() -> int:
	return GORJETA_PALDENTE if comprada else 0
