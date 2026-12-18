class_name PeneiraDoPaoDeQueijoDoBar
extends RefCounted

## Fatia 2998: a peneira do pao de queijo do bar de palha escorria o queijo da fornada e a visita que esperou na peneira do pao de queijo recebeu o primeiro quente da bandeja e cada visita rendia prata

const PRECO_PENEIRAPAODEQUEIJO := 7843
const GORJETA_PENEIRAPAODEQUEIJO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRAPAODEQUEIJO)
	comprada = true

static func gorjeta_peneirapaodequeijo() -> int:
	return GORJETA_PENEIRAPAODEQUEIJO if comprada else 0
