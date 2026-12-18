class_name CascalhoDoQuintal
extends RefCounted

## Fatia 2576: O cascalho do quintal, de rio e de patience, que range devagar quando chega visita que o morador gosta.

const PRECO_cascalho := 6577
const GORJETA_cascalho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cascalho)
	comprada = true

static func gorjeta_cascalho() -> int:
	return GORJETA_cascalho if comprada else 0
