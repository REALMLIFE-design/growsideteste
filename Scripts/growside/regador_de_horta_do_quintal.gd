class_name RegadorDeHortaDoQuintal
extends RefCounted

## Fatia 3822: Regador de Horta do Quintal, O regador de horta do quintal molhava as plantas da horta da visita..

const PRECO_HORTA := 9485
const GORJETA_HORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HORTA)
	comprada = true

static func gorjeta_horta() -> int:
	return GORJETA_HORTA if comprada else 0
