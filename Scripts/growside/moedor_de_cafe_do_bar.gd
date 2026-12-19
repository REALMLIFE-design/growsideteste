class_name MoedorDeCafeDoBar
extends RefCounted

## Fatia 4002: Moedor de Cafe do Bar, O cafe era moido para as bebidas do bar..

const PRECO_CAFE_MOEDOR := 9665
const GORJETA_CAFE_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAFE_MOEDOR)
	comprada = true

static func gorjeta_cafe_moedor() -> int:
	return GORJETA_CAFE_MOEDOR if comprada else 0
