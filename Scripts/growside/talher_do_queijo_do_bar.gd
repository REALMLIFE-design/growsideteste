class_name TalherDoQueijoDoBar
extends RefCounted

## Fatia 3412: Talher do queijo, o talher de queijo coalho no bar derretia no carvão e abria conversa de mesa.

const PRECO_TALHERQUEIJO := 9075
const GORJETA_TALHERQUEIJO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TALHERQUEIJO)
	comprada = true

static func gorjeta_talherqueijo() -> int:
	return GORJETA_TALHERQUEIJO if comprada else 0
