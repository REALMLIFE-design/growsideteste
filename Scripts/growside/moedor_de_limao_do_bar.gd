class_name MoedorDeLimaoDoBar
extends RefCounted

## Fatia 3942: Moedor de Limao do Bar, O limao era moido para as bebidas do bar..

const PRECO_LIMAO_MOEDOR := 9605
const GORJETA_LIMAO_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMAO_MOEDOR)
	comprada = true

static func gorjeta_limao_moedor() -> int:
	return GORJETA_LIMAO_MOEDOR if comprada else 0
