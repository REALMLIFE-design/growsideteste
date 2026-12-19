class_name CovaDaMelaoDoQuintal
extends RefCounted

## Fatia 3291: No quintal do Nino, uma cova de melao casca de sapo, doce de colher no calor de janeiro.

const PRECO_COVAMELAO := 8722
const GORJETA_COVAMELAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMELAO)
	comprada = true

static func gorjeta_gorjeta_covamelao() -> int:
	return GORJETA_COVAMELAO if comprada else 0
