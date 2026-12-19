class_name VasoDeFlorDoQuintal
extends RefCounted

## Fatia 2246: vaso de flor que enfeitava o portao e cada visita rendia prata

const PRECO_VASOFLOR := 5587
const GORJETA_VASOFLOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VASOFLOR)
	comprada = true

static func gorjeta_vasoflor() -> int:
	return GORJETA_VASOFLOR if comprada else 0
