class_name CovaDaJamelaoDoQuintal
extends RefCounted

## Fatia 3361: Cova do jamelao no quintal, fruta roxa que mancha a lingua e tinge o chao debaixo da arvore.

const PRECO_COVAJAMELAO := 8932
const GORJETA_COVAJAMELAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAJAMELAO)
	comprada = true

static func gorjeta_covajamelao() -> int:
	return GORJETA_COVAJAMELAO if comprada else 0
