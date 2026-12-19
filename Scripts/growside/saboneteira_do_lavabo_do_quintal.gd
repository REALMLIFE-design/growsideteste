class_name SaboneteiraDoLavaboDoQuintal
extends RefCounted

## Fatia 3501: Saboneteira do lavabo, a saboneteira do lavabo no quintal guardava o sabonete seco e cheirava casa limpa.

const PRECO_LAVABO := 9164
const GORJETA_LAVABO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAVABO)
	comprada = true

static func gorjeta_lavabo() -> int:
	return GORJETA_LAVABO if comprada else 0
