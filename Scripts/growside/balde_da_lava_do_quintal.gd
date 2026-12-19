class_name BaldeDaLavaDoQuintal
extends RefCounted

## Fatia 2731: o balde da lavagem do quintal acumulava o sabão da roupa do domingo e a visita que dava um trato na enxuga ficava para o almoço e cada visita rendia prata

const PRECO_BALDELAVA := 7042
const GORJETA_BALDELAVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALDELAVA)
	comprada = true

static func gorjeta_baldelava() -> int:
	return GORJETA_BALDELAVA if comprada else 0
