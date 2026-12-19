class_name MoedorDeSementesDoBar
extends RefCounted

## Fatia 3972: Moedor de Sementes do Bar, As sementes eram moidas para as bebidas do bar..

const PRECO_SEMENTES_MOEDOR := 9635
const GORJETA_SEMENTES_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SEMENTES_MOEDOR)
	comprada = true

static func gorjeta_sementes_moedor() -> int:
	return GORJETA_SEMENTES_MOEDOR if comprada else 0
