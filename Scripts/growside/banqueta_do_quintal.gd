class_name BanquetaDoQuintal
extends RefCounted

## Fatia 2191: a banqueta do quintal descansava a tardinha no lugar de sempre e cada visita rendia prata

const PRECO_BANQUETA := 5422
const GORJETA_BANQUETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANQUETA)
	comprada = true

static func gorjeta_banqueta() -> int:
	return GORJETA_BANQUETA if comprada else 0
