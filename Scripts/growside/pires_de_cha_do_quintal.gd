class_name PiresDeChaDoQuintal
extends RefCounted

## Fatia 3647: Pires de Cha do Quintal, O pires de cha do quintal acompanhava a xicara da dona no fim da tarde..

const PRECO_PIRES := 9310
const GORJETA_PIRES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIRES)
	comprada = true

static func gorjeta_pires() -> int:
	return GORJETA_PIRES if comprada else 0
