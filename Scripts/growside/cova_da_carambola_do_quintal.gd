class_name CovaDaCarambolaDoQuintal
extends RefCounted

## Fatia 3311: Cova da caramboleira no quintal, fruta estrela que o Levi fatia pra sobremesa do almoco.

const PRECO_COVACARAMBOLA := 8782
const GORJETA_COVACARAMBOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACARAMBOLA)
	comprada = true

static func gorjeta_covacarambola() -> int:
	return GORJETA_COVACARAMBOLA if comprada else 0
