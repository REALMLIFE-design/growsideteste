class_name MoedorDeCascasDoBar
extends RefCounted

## Fatia 3962: Moedor de Cascas do Bar, As cascas eram moidas para as bebidas do bar..

const PRECO_CASCAS_MOEDOR := 9625
const GORJETA_CASCAS_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASCAS_MOEDOR)
	comprada = true

static func gorjeta_cascas_moedor() -> int:
	return GORJETA_CASCAS_MOEDOR if comprada else 0
