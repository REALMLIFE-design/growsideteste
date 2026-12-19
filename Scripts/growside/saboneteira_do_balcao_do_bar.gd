class_name SaboneteiraDoBalcaoDoBar
extends RefCounted

## Fatia 3511: Saboneteira do balcao, a saboneteira do balcao no bar guardava o sabonete da mao e cheirava bar limpo.

const PRECO_SABONETEIRA := 9174
const GORJETA_SABONETEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SABONETEIRA)
	comprada = true

static func gorjeta_saboneteira() -> int:
	return GORJETA_SABONETEIRA if comprada else 0
