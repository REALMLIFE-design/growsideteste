class_name VasoDeErvaDoQuintal
extends RefCounted

## Fatia 2141: o vaso de erva do quintal temperava o chá da tarde no canteiro de sempre e cada visita rendia prata

const PRECO_VASOERVA := 5272
const GORJETA_VASOERVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VASOERVA)
	comprada = true

static func gorjeta_vasoerva() -> int:
	return GORJETA_VASOERVA if comprada else 0
