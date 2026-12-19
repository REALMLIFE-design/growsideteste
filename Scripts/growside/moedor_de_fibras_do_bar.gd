class_name MoedorDeFibrasDoBar
extends RefCounted

## Fatia 3982: Moedor de Fibras do Bar, As fibras eram moidas para as bebidas do bar..

const PRECO_FIBRAS_MOEDOR := 9645
const GORJETA_FIBRAS_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FIBRAS_MOEDOR)
	comprada = true

static func gorjeta_fibras_moedor() -> int:
	return GORJETA_FIBRAS_MOEDOR if comprada else 0
