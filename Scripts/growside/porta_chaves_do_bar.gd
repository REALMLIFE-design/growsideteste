class_name PortaChavesDoBar
extends RefCounted

## Fatia 1268: o porta-chaves de couro atrás do balcão do bar guardava a chave do boteco com fita vermelha e a visita que esquecia a chave dormia na calçada segura e cada visita rendia prata

const PRECO_CHAVES := 2653
const GORJETA_CHAVES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAVES)
	comprada = true

static func gorjeta_chaves() -> int:
	return GORJETA_CHAVES if comprada else 0
