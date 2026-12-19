class_name PortinhaDoPonto
extends RefCounted

## Fatia 1782: a portinha do ponto tocava a campainha antiga na entrada e a visita que abria a portinha do ponto era recebida pelo nome e cada visita rendia prata

const PRECO_portinha := 4195
const GORJETA_portinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_portinha)
	comprada = true

static func gorjeta_portinha() -> int:
	return GORJETA_portinha if comprada else 0
