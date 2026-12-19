class_name CoadorDeCafeDoQuintal
extends RefCounted

## Fatia 3593: Coador de Cafe do Quintal, O coador de cafe do quintal coava o cafe coado na hora para a visita..

const PRECO_CAFE := 9256
const GORJETA_CAFE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAFE)
	comprada = true

static func gorjeta_cafe() -> int:
	return GORJETA_CAFE if comprada else 0
