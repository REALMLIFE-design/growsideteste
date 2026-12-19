class_name BaldeDeAguaDoQuintal
extends RefCounted

## Fatia 3437: Balde de agua, o balde de agua no quintal enchia a regadora e molhava a horta da manha.

const PRECO_BALDEAGUA := 9100
const GORJETA_BALDEAGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALDEAGUA)
	comprada = true

static func gorjeta_baldeagua() -> int:
	return GORJETA_BALDEAGUA if comprada else 0
