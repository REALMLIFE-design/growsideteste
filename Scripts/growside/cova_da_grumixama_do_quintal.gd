class_name CovaDaGrumixamaDoQuintal
extends RefCounted

## Fatia 3366: Cova da grumixameira no quintal, cereja nativa escura que doce mais que compota de fazenda.

const PRECO_COVAGRUMIXAMA := 8947
const GORJETA_COVAGRUMIXAMA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAGRUMIXAMA)
	comprada = true

static func gorjeta_covagrumixama() -> int:
	return GORJETA_COVAGRUMIXAMA if comprada else 0
