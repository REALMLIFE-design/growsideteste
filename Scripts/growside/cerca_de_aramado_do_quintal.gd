class_name CercaDeAramadoDoQuintal
extends RefCounted

## Fatia 2316: cerca de aramado que cercava a horta da casa e cada visita rendia prata

const PRECO_CERCAARAME := 5797
const GORJETA_CERCAARAME := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CERCAARAME)
	comprada = true

static func gorjeta_cercaarame() -> int:
	return GORJETA_CERCAARAME if comprada else 0
