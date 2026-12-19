class_name EscovaDeRoupasDoBar
extends RefCounted

## Fatia 3673: Escova de Roupas do Bar, A escova de roupas do bar tirava a poeira da roupa da visita antes de sentar..

const PRECO_ROUPAS := 9336
const GORJETA_ROUPAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROUPAS)
	comprada = true

static func gorjeta_roupas() -> int:
	return GORJETA_ROUPAS if comprada else 0
