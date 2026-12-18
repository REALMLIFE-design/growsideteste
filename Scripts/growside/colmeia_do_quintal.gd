class_name ColmeiaDoQuintal
extends RefCounted

## Fatia 1521: a colmeia de caixa no canto do quintal doava o mel das flores da vizinhança e a visita que provava o mel pedia o pote pra levar e cada visita rendia prata

const PRECO_colmeia := 3412
const GORJETA_colmeia := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_colmeia)
	comprada = true

static func gorjeta_colmeia() -> int:
	return GORJETA_colmeia if comprada else 0
