class_name MoedorDeTrigoDoBar
extends RefCounted

## Fatia 4032: Moedor de Trigo do Bar, O trigo era moido para as bebidas do bar..

const PRECO_TRIGO_MOEDOR := 9695
const GORJETA_TRIGO_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRIGO_MOEDOR)
	comprada = true

static func gorjeta_trigo_moedor() -> int:
	return GORJETA_TRIGO_MOEDOR if comprada else 0
