class_name TalherDoPaoDeQueijoDoBar
extends RefCounted

## Fatia 2988: o talher do pao de queijo do bar de garfo torto era o talher oficial da tarde e a visita que partiu o pao de queijo com o talher do pao de queijo meteu o queijo esticado de primeira e cada visita rendia prata

const PRECO_TALHERPAODEQUEIJO := 7813
const GORJETA_TALHERPAODEQUEIJO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TALHERPAODEQUEIJO)
	comprada = true

static func gorjeta_talherpaodequeijo() -> int:
	return GORJETA_TALHERPAODEQUEIJO if comprada else 0
