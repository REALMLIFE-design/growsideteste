class_name CortinaDaCadeiraDoAdego
extends RefCounted

## Fatia 3035: a cortina da cadeira do adego de chita azul separava o assento da janela do vento da rua e a visita que conversou atrás da cortina da cadeira ficou até fechar a casa e cada visita rendia prata

const PRECO_CORTINACADEIRA := 7954
const GORJETA_CORTINACADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTINACADEIRA)
	comprada = true

static func gorjeta_cortinacadeira() -> int:
	return GORJETA_CORTINACADEIRA if comprada else 0
