class_name BauDeFreteDaAdega
extends RefCounted

## Fatia 2095: o bau de frete da adega trouxe o pedido do interior com o cadeado enferrujado de sempre e o fregues que conferiu o bau de frete da adega e cada visita rendia prata

const PRECO_BAUFRETE := 5134
const GORJETA_BAUFRETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BAUFRETE)
	comprada = true

static func gorjeta_baufrete() -> int:
	return GORJETA_BAUFRETE if comprada else 0
