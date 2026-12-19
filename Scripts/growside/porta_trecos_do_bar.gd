class_name PortaTrecosDoBar
extends RefCounted

## Fatia 2608: caixa de madeira com isqueiro e palitos no bar

const PRECO_PORTATRECOS := 6673
const GORJETA_PORTATRECOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTATRECOS)
	comprada = true

static func gorjeta_portatrecos() -> int:
	return GORJETA_PORTATRECOS if comprada else 0
