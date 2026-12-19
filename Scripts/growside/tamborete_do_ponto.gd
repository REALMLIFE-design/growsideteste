class_name TamboreteDoPonto
extends RefCounted

## Fatia 2677: o tamborete do ponto de tres pes, assento de encaixe onde sentava quem esperava o ultimo carro

const PRECO_TAMBORETE := 6880
const GORJETA_TAMBORETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMBORETE)
	comprada = true

static func gorjeta_tamborete() -> int:
	return GORJETA_TAMBORETE if comprada else 0
