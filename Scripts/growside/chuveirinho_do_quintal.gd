class_name ChuveirinhoDoQuintal
extends RefCounted

## Fatia 2451: O chuveirinho de lata na parede do quintal, que no verao vira destino certo dos netos e no inverno vira hospital de plantas.

const PRECO_chuveirinho := 6202
const GORJETA_chuveirinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chuveirinho)
	comprada = true

static func gorjeta_chuveirinho() -> int:
	return GORJETA_chuveirinho if comprada else 0
