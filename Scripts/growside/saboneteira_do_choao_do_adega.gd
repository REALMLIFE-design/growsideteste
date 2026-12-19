class_name SaboneteiraDoChoaoDoAdega
extends RefCounted

## Fatia 3471: Saboneteira do choao, a saboneteira do choao na adega guardava o sabonete seco e cheirava cozinha limpa.

const PRECO_SABONETEIRA := 9134
const GORJETA_SABONETEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SABONETEIRA)
	comprada = true

static func gorjeta_saboneteira() -> int:
	return GORJETA_SABONETEIRA if comprada else 0
