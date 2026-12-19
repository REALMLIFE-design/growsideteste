class_name SaboneteiraDoLavaboDoBar
extends RefCounted

## Fatia 3521: Saboneteira do lavabo, a saboneteira do lavabo no bar guardava o sabonete seco e cheirava bar limpo.

const PRECO_LAVABO := 9184
const GORJETA_LAVABO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAVABO)
	comprada = true

static func gorjeta_lavabo() -> int:
	return GORJETA_LAVABO if comprada else 0
