class_name BanquinhoDeFrenteDaEsquina
extends RefCounted

## Fatia 2519: O banquinho de frente da esquina, da porta de casa, reservado pro vizinho que passa contando o boato do dia.

const PRECO_banfrente := 6406
const GORJETA_banfrente := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_banfrente)
	comprada = true

static func gorjeta_banfrente() -> int:
	return GORJETA_banfrente if comprada else 0
