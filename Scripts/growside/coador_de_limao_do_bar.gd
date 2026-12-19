class_name CoadorDeLimaoDoBar
extends RefCounted

## Fatia 3927: Coador de Limao do Bar, O coador de limao do bar preparava suco para a visita..

const PRECO_COADOR_LIMAO := 9590
const GORJETA_COADOR_LIMAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_LIMAO)
	comprada = true

static func gorjeta_coador_limao() -> int:
	return GORJETA_COADOR_LIMAO if comprada else 0
