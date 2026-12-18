class_name VaraDePescarDoPonto
extends RefCounted

## Fatia 2507: A vara de pescar do ponto, de bambu amarrado com arame, que ja trouxe peixe pra festa e historia pra vida.

const PRECO_varpesca := 6370
const GORJETA_varpesca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_varpesca)
	comprada = true

static func gorjeta_varpesca() -> int:
	return GORJETA_varpesca if comprada else 0
