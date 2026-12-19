class_name ChineloDoVaralDoQuintal
extends RefCounted

## Fatia 3442: Chinelo do varal, o chinelo no varal do quintal secava ao sol e pareava o pe da visita.

const PRECO_CHINELO := 9105
const GORJETA_CHINELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHINELO)
	comprada = true

static func gorjeta_chinelo() -> int:
	return GORJETA_CHINELO if comprada else 0
