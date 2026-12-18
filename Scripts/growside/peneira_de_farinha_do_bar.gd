class_name PeneiraDeFarinhaDoBar
extends RefCounted

## Fatia 2098: a peneira de farinha do bar peneirou a farofa do petisco com a tela furada de sempre e o fregues que provou a farofa da peneira de farinha do bar e cada visita rendia prata

const PRECO_PENEIRAFARINHA := 5143
const GORJETA_PENEIRAFARINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRAFARINHA)
	comprada = true

static func gorjeta_peneirafarinha() -> int:
	return GORJETA_PENEIRAFARINHA if comprada else 0
