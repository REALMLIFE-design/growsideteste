class_name ReservatorioDeAguaDoQuintal
extends RefCounted

## Fatia 2431: O reservatorio de fibra no alto do quintal, pintado de azul-céu pela dona da casa, que garante a rega dos canteiros no verão.

const PRECO_reservatorio := 6142
const GORJETA_reservatorio := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_reservatorio)
	comprada = true

static func gorjeta_reservatorio() -> int:
	return GORJETA_reservatorio if comprada else 0
