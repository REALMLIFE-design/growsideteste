class_name MoinhoDeCafeDoBar
extends RefCounted

## Fatia 3872: Moinho de Cafe do Bar, O moinho de cafe do bar moia os graos para as bebidas..

const PRECO_MOEDOR_CAFE := 9535
const GORJETA_MOEDOR_CAFE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDOR_CAFE)
	comprada = true

static func gorjeta_moedor_cafe() -> int:
	return GORJETA_MOEDOR_CAFE if comprada else 0
