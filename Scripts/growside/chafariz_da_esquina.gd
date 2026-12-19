class_name ChafarizDaEsquina
extends RefCounted

## Fatia 1734: o chafariz da esquina refrescava o bairro no meio da praça pequena e a visita que mojava a mão no chafariz da esquina levava a água da história e cada visita rendia prata

const PRECO_chafariz := 4051
const GORJETA_chafariz := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chafariz)
	comprada = true

static func gorjeta_chafariz() -> int:
	return GORJETA_chafariz if comprada else 0
